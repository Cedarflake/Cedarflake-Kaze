package org.localsend.localsend_app

import android.content.ContentResolver
import android.content.ContentUris
import android.content.Context
import android.net.Uri
import android.os.Build
import android.os.CancellationSignal
import android.os.Handler
import android.os.Looper
import android.os.ParcelFileDescriptor
import android.provider.DocumentsContract
import android.provider.MediaStore
import android.webkit.MimeTypeMap
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.Locale
import java.util.concurrent.ArrayBlockingQueue
import java.util.concurrent.RejectedExecutionException
import java.util.concurrent.ThreadPoolExecutor
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicReference

/**
 * Receives into user-granted document trees without interpreting an opaque
 * document ID as a file path. A child is opened for writing only after both
 * snapshots prove it is a fresh, empty direct child. SAF providers may not
 * provide trustworthy ownership/deletion semantics, so this class never
 * deletes a document, even on failure.
 */
internal class AndroidSafReceiver(context: Context) {
    private val resolver = context.applicationContext.contentResolver
    private val ownerPackage = context.applicationContext.packageName
    private val handler = Handler(Looper.getMainLooper())
    private val retired = AtomicBoolean()
    private val activeCancellation = AtomicReference<CancellationSignal?>()
    private val executor = ThreadPoolExecutor(
        1, 1, 0L, TimeUnit.MILLISECONDS, ArrayBlockingQueue<Runnable>(128),
        { task -> Thread(task, "Kaze-SAF-receive") }
    )

    // A checksum retry can only truncate an exact document created by this
    // engine, provided the original parent still lists the same ID/name/type.
    // Bounded memory; an evicted proof fails closed (never falls back to URI-only).
    private data class RetryProof(val parent: Parent, val child: SafChild)
    private val retries = LinkedHashMap<String, RetryProof>()

    private data class Parent(val uri: Uri, val identity: SafParentIdentity)

    private companion object {
        // One bounded cancellation worker across all engine generations. If
        // a provider never responds, retired checks still prohibit a late open
        // or native descriptor handoff, even if cancellation cannot be queued.
        val cancellationExecutor = ThreadPoolExecutor(
            0, 1, 30L, TimeUnit.SECONDS, ArrayBlockingQueue<Runnable>(16),
            { task -> Thread(task, "Kaze-SAF-cancel").also { it.isDaemon = true } }
        )
        const val MAX_CHILDREN = 100_000
        const val MAX_LISTING_CHARACTERS = 16_000_000L
    }

    private sealed interface Reply {
        fun close() {}
        data class Directory(val uri: String) : Reply
        data class Descriptor(val descriptor: ParcelFileDescriptor, val uri: String? = null) : Reply {
            override fun close() { runCatching { descriptor.close() } }
        }
    }

    /**
     * The Activity can change without changing engines. Only retire this
     * worker when its engine retires. Queued operations then reject, and any
     * descriptor not yet handed off to Dart stays native-owned and is closed.
     */
    fun retire() {
        if (retired.compareAndSet(false, true)) {
            executor.shutdown()
            // Cancelling a remote provider may itself perform a Binder call.
            // Keep engine retirement nonblocking on the Activity's main thread.
            activeCancellation.get()?.let { signal ->
                runCatching { cancellationExecutor.execute { runCatching { signal.cancel() } } }
            }
        }
    }

    fun createDirectory(call: MethodCall, result: MethodChannel.Result) = submit(result) { signal ->
        val parent = parent(Uri.parse(requireNotNull(call.argument<String>("documentUri"))), signal)
        val name = requireNotNull(call.argument<String>("directoryName"))
        Reply.Directory(directory(parent, name, signal).uri.toString())
    }

    fun resolveExternalStorageDirectory(call: MethodCall, result: MethodChannel.Result) = submit(result) { signal ->
        val volume = requireNotNull(call.argument<String>("volumeId"))
        require(volume.matches(Regex("[0-9a-fA-F]{4}-[0-9a-fA-F]{4}"))) { "Invalid external storage ID" }
        val directoryPath = requireNotNull(call.argument<String>("directoryPath")).trimEnd('/')
        val target = if (directoryPath.isEmpty()) emptyList() else directoryPath.split('/')
        val peerSegments = requireNotNull(call.argument<List<String>>("subdirectories"))
        (target + peerSegments).forEach(::validateSafReceiveName)

        // Only this system provider uses volume:path IDs. Recover an actual
        // persisted grant rather than manufacturing a new tree URI from the path.
        val matching = resolver.persistedUriPermissions.mapNotNull { permission ->
            val uri = permission.uri
            if (!permission.isReadPermission || !permission.isWritePermission ||
                uri.authority != "com.android.externalstorage.documents" || !DocumentsContract.isTreeUri(uri)) {
                return@mapNotNull null
            }
            val suffix = grantedExternalStorageSuffix(volume, DocumentsContract.getTreeDocumentId(uri), target)
                ?: return@mapNotNull null
            Pair(uri, suffix)
        }.minByOrNull { it.second.size } ?: error("No writable directory grant covers the external storage destination")
        var directory = parent(matching.first, signal)
        for (name in matching.second + peerSegments) {
            directory = directory(directory, name, signal)
        }
        Reply.Directory(directory.uri.toString())
    }

    fun createFile(call: MethodCall, result: MethodChannel.Result) = submit(result) { signal ->
        val parent = parent(Uri.parse(requireNotNull(call.argument<String>("parentUri"))), signal)
        val name = requireNotNull(call.argument<String>("fileName"))
        val extension = name.substringAfterLast('.', "").lowercase(Locale.ROOT)
        val mime = MimeTypeMap.getSingleton().getMimeTypeFromExtension(extension) ?: "application/octet-stream"
        proof(parent, signal).file(name, mime) { child ->
            val uri = DocumentsContract.buildDocumentUriUsingTree(parent.uri, child.id)
            ensureActive(signal)
            val descriptor = checkNotNull(resolver.openFileDescriptor(uri, "wt", signal)) {
                "The content provider did not return a file descriptor"
            }
            try {
                ensureActive(signal)
                // Remember only verified, successfully opened documents.
                if (retries.size >= 8192) retries.remove(retries.keys.first())
                retries[uri.toString()] = RetryProof(parent, child)
                Reply.Descriptor(descriptor, uri.toString())
            } catch (e: Exception) {
                descriptor.close()
                throw e
            }
        }
    }

    fun reopen(call: MethodCall, result: MethodChannel.Result) = submit(result) { signal ->
        val uriString = requireNotNull(call.argument<String>("uri"))
        val uri = Uri.parse(uriString)
        if (Build.VERSION.SDK_INT >= 29 && uri.authority == MediaStore.AUTHORITY) {
            // MediaStore retries keep their established (app-owned pending
            // row) path. Refuse any published or foreign row.
            verifyPendingMedia(uri, signal)
        } else {
            val retry = checkNotNull(retries[uriString]) { "Unowned receive document" }
            val parent = parent(retry.parent.uri, signal)
            verifySafRetry(parent.identity, retry.child, snapshot(parent, signal))
            check(DocumentsContract.buildDocumentUriUsingTree(parent.uri, retry.child.id) == uri) {
                "Receive document URI changed"
            }
        }
        ensureActive(signal)
        Reply.Descriptor(checkNotNull(resolver.openFileDescriptor(uri, "wt", signal)) {
            "The content provider did not return a file descriptor"
        })
    }

    private fun ensureActive(signal: CancellationSignal) {
        if (retired.get()) signal.cancel()
        signal.throwIfCanceled()
    }

    private fun parent(uri: Uri, signal: CancellationSignal): Parent {
        ensureActive(signal)
        check(uri.scheme == ContentResolver.SCHEME_CONTENT && !uri.authority.isNullOrEmpty() &&
            uri.query == null && uri.fragment == null) { "Invalid document tree URI" }
        val segments = uri.pathSegments
        check((segments.size == 2 || segments.size == 4) && segments[0] == "tree" &&
            segments[1].isNotEmpty() && (segments.size == 2 || (segments[2] == "document" && segments[3].isNotEmpty()))) {
            "Expected a document tree URI"
        }
        val treeId = DocumentsContract.getTreeDocumentId(uri)
        val documentId = if (segments.size == 2) treeId else DocumentsContract.getDocumentId(uri)
        val authority = requireNotNull(uri.authority)
        check(resolver.persistedUriPermissions.any {
            it.isReadPermission && it.isWritePermission && it.uri.authority == authority &&
                DocumentsContract.isTreeUri(it.uri) && DocumentsContract.getTreeDocumentId(it.uri) == treeId
        }) { "Receive directory is no longer granted" }

        val canonical = DocumentsContract.buildDocumentUriUsingTree(uri, documentId)
        // Query using the tree-bound URI, so the provider enforces tree
        // membership. Parent must itself be the requested directory.
        val columns = arrayOf(DocumentsContract.Document.COLUMN_DOCUMENT_ID, DocumentsContract.Document.COLUMN_MIME_TYPE)
        val cursor = checkNotNull(resolver.query(canonical, columns, null, null, null, signal)) {
            "Could not validate receive directory"
        }
        cursor.use {
            checkCompleteListing(it)
            val idIndex = it.getColumnIndexOrThrow(columns[0])
            val mimeIndex = it.getColumnIndexOrThrow(columns[1])
            check(it.moveToFirst() && it.getString(idIndex) == documentId &&
                it.getString(mimeIndex) == SAF_DIRECTORY_MIME && !it.moveToNext()) {
                "Document provider did not identify the receive directory"
            }
        }
        return Parent(canonical, SafParentIdentity(authority, treeId, documentId))
    }

    private fun directory(parent: Parent, name: String, signal: CancellationSignal): Parent {
        val child = proof(parent, signal).directory(name)
        val childUri = DocumentsContract.buildDocumentUriUsingTree(parent.uri, child.id)
        return parent(childUri, signal)
    }

    private fun proof(parent: Parent, signal: CancellationSignal) = SafDocumentProof(
        parent.identity,
        list = { snapshot(parent, signal) },
        create = { name, mime ->
            ensureActive(signal)
            // createDocument does not expose a cancellation signal. If it
            // finishes after retirement, do not open or delete the result.
            val uri = checkNotNull(DocumentsContract.createDocument(resolver, parent.uri, mime, name)) {
                "Could not create receive document"
            }
            ensureActive(signal)
            check(uri.scheme == ContentResolver.SCHEME_CONTENT && !uri.authority.isNullOrEmpty() &&
                uri.query == null && uri.fragment == null) { "Invalid created document URI" }
            val segments = uri.pathSegments
            val tree = when {
                segments.size == 2 && segments[0] == "document" -> null
                segments.size == 4 && segments[0] == "tree" && segments[2] == "document" ->
                    DocumentsContract.getTreeDocumentId(uri)
                else -> error("Expected a created document URI")
            }
            SafReturnedIdentity(requireNotNull(uri.authority), tree, DocumentsContract.getDocumentId(uri))
        }
    )

    private fun snapshot(parent: Parent, signal: CancellationSignal): SafChildSnapshot {
        ensureActive(signal)
        val childrenUri = DocumentsContract.buildChildDocumentsUriUsingTree(parent.uri, parent.identity.documentId)
        val columns = arrayOf(
            DocumentsContract.Document.COLUMN_DOCUMENT_ID, DocumentsContract.Document.COLUMN_DISPLAY_NAME,
            DocumentsContract.Document.COLUMN_MIME_TYPE, DocumentsContract.Document.COLUMN_SIZE
        )
        val cursor = checkNotNull(resolver.query(childrenUri, columns, null, null, null, signal)) {
            "Could not enumerate the receive directory"
        }
        return cursor.use {
            checkCompleteListing(it)
            val idIndex = it.getColumnIndexOrThrow(columns[0])
            val nameIndex = it.getColumnIndexOrThrow(columns[1])
            val mimeIndex = it.getColumnIndexOrThrow(columns[2])
            val sizeIndex = it.getColumnIndexOrThrow(columns[3])
            val children = mutableListOf<SafChild>()
            var characters = 0L
            while (it.moveToNext()) {
                ensureActive(signal)
                val id = checkNotNull(it.getString(idIndex))
                val name = checkNotNull(it.getString(nameIndex))
                val mime = checkNotNull(it.getString(mimeIndex))
                val size = if (it.isNull(sizeIndex)) null else it.getLong(sizeIndex)
                characters += id.length.toLong() + name.length + mime.length
                check(children.size < MAX_CHILDREN && characters <= MAX_LISTING_CHARACTERS) {
                    "Receive directory is too large to verify safely"
                }
                children.add(SafChild(id, name, mime, size))
            }
            checkCompleteListing(it)
            SafChildSnapshot(children)
        }
    }

    private fun checkCompleteListing(cursor: android.database.Cursor) {
        check(!cursor.extras.getBoolean(DocumentsContract.EXTRA_LOADING, false) &&
            cursor.extras.getString(DocumentsContract.EXTRA_ERROR).isNullOrEmpty()) {
            "Document provider returned an incomplete listing"
        }
    }

    @android.annotation.TargetApi(29)
    private fun verifyPendingMedia(uri: Uri, signal: CancellationSignal) {
        val id = ContentUris.parseId(uri)
        val volume = MediaStore.VOLUME_EXTERNAL_PRIMARY
        val collections = listOf(
            MediaStore.Downloads.getContentUri(volume),
            MediaStore.Images.Media.getContentUri(volume),
            MediaStore.Video.Media.getContentUri(volume)
        )
        check(id > 0 && collections.any { ContentUris.withAppendedId(it, id) == uri }) {
            "Unowned receive media URI"
        }
        val columns = arrayOf(MediaStore.MediaColumns.IS_PENDING, MediaStore.MediaColumns.OWNER_PACKAGE_NAME)
        checkNotNull(resolver.query(uri, columns, null, null, null, signal)).use { cursor ->
            check(cursor.moveToFirst() && cursor.getInt(cursor.getColumnIndexOrThrow(columns[0])) == 1 &&
                cursor.getString(cursor.getColumnIndexOrThrow(columns[1])) == ownerPackage && !cursor.moveToNext()) {
                "Receive media item is not owned and pending"
            }
        }
    }

    private fun submit(result: MethodChannel.Result, operation: (CancellationSignal) -> Reply) {
        fun fail(code: String, e: Exception) {
            handler.post { runCatching { result.error(code, e.message ?: "Storage operation failed", null) } }
        }
        if (retired.get()) {
            result.error("ENGINE_RETIRED", "Receive engine is being retired", null)
            return
        }
        try {
            executor.execute {
                val signal = CancellationSignal()
                activeCancellation.set(signal)
                var reply: Reply? = null
                try {
                    if (retired.get()) signal.cancel()
                    ensureActive(signal)
                    val ready = operation(signal)
                    reply = ready
                    ensureActive(signal)
                    // Hand off descriptor ownership only on the main thread
                    // while this engine is still alive. Retirement runs there,
                    // too, so it cannot interleave with the ownership handoff.
                    if (handler.post { deliver(result, ready) }) reply = null
                } catch (e: Exception) {
                    fail(if (retired.get()) "ENGINE_RETIRED" else "STORAGE_ERROR", e)
                } finally {
                    reply?.close()
                    activeCancellation.compareAndSet(signal, null)
                }
            }
        } catch (e: RejectedExecutionException) {
            result.error(if (retired.get()) "ENGINE_RETIRED" else "BUSY", "Receive storage queue is unavailable", null)
        }
    }

    private fun deliver(result: MethodChannel.Result, reply: Reply) {
        if (retired.get()) {
            reply.close()
            runCatching { result.error("ENGINE_RETIRED", "Receive engine is being retired", null) }
            return
        }
        when (reply) {
            is Reply.Directory -> runCatching { result.success(reply.uri) }
            is Reply.Descriptor -> {
                var ownedFd: Int? = null
                try {
                    reply.descriptor.use {
                        ownedFd = it.detachFd()
                        val fd = checkNotNull(ownedFd)
                        result.success(if (reply.uri == null) fd else mapOf("uri" to reply.uri, "fd" to fd))
                        ownedFd = null // Native consumer now owns the detached descriptor.
                    }
                } catch (e: Exception) {
                    ownedFd?.let { fd -> runCatching { ParcelFileDescriptor.adoptFd(fd).close() } }
                    runCatching { result.error("OPEN_FAILED", e.message, null) }
                }
            }
        }
    }
}
