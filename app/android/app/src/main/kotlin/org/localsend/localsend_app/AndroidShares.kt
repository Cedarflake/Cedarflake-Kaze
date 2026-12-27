package org.localsend.localsend_app

import android.content.ContentResolver
import android.content.Context
import android.content.Intent
import android.database.Cursor
import android.net.Uri
import android.os.Build
import android.os.CancellationSignal
import android.os.Handler
import android.os.Looper
import android.os.ParcelFileDescriptor
import android.provider.DocumentsContract
import android.provider.MediaStore
import android.provider.OpenableColumns
import android.system.Os
import android.system.OsConstants
import android.webkit.MimeTypeMap
import io.flutter.plugin.common.EventChannel
import java.io.File
import java.util.concurrent.Executors

/** The activity can receive several shares before Dart has subscribed. Keep them in arrival order. */
internal class AndroidShares {
    private val pending = ArrayDeque<Intent>()
    private val worker = Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())
    private var listener: EventChannel.EventSink? = null
    private var context: Context? = null
    private var reading = false
    private var pendingHome = false
    var canReturnToSource = false
        private set
    val hasPending: Boolean get() = pending.isNotEmpty()

    fun accept(intent: Intent): Boolean {
        if (intent.action != Intent.ACTION_SEND && intent.action != Intent.ACTION_SEND_MULTIPLE) return false
        if (intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY == 0) {
            canReturnToSource = true
            pending.addLast(intent)
            deliverNext()
        }
        return true
    }

    // A sent share now belongs to the ordinary transfer workspace. Do not
    // discard a second share that may have arrived while the sheet closes.
    fun promoteToHome() {
        if (!hasPending) canReturnToSource = false
    }

    // A launcher tap supersedes external content, including an in-flight URI
    // read. An ordinary resume (such as returning from a picker) does not.
    fun openHome() {
        if (canReturnToSource) {
            canReturnToSource = false
            pending.clear()
        }
        // A normal launcher tap must also surface a still-active transfer.
        pendingHome = true
        deliverNext()
    }

    fun handler(app: Context) = object : EventChannel.StreamHandler {
        override fun onListen(arguments: Any?, events: EventChannel.EventSink) {
            context = app
            listener = events
            deliverNext()
        }

        override fun onCancel(arguments: Any?) {
            listener = null
        }
    }

    fun close() {
        listener = null
        pending.clear()
        worker.shutdownNow()
    }

    private fun deliverNext() {
        val app = context ?: return
        val sink = listener ?: return
        if (pendingHome) {
            pendingHome = false
            sink.success("home")
        }
        if (reading || pending.isEmpty()) return
        val intent = pending.first()
        reading = true
        // Warm starts also need a signal before the provider resolves the first URI.
        sink.success("reading")
        worker.execute {
            val batch = runCatching { readShare(app, intent) }.getOrElse {
                mapOf("files" to emptyList<Any>(), "skipped" to 1)
            }
            main.post {
                reading = false
                if (listener != null && pending.firstOrNull() === intent) {
                    pending.removeFirst()
                    listener?.success(batch)
                }
                deliverNext()
            }
        }
    }
}

@Suppress("DEPRECATION")
internal fun androidShareUris(intent: Intent): List<Uri> {
    val streams = if (intent.action == Intent.ACTION_SEND_MULTIPLE) {
        intent.getParcelableArrayListExtra<Uri>(Intent.EXTRA_STREAM).orEmpty()
    } else {
        listOfNotNull(intent.getParcelableExtra<Uri>(Intent.EXTRA_STREAM))
    }
    return streams.ifEmpty {
        intent.clipData?.let { clip -> (0 until clip.itemCount).mapNotNull { clip.getItemAt(it).uri } }.orEmpty()
    }.distinct()
}

private fun readShare(context: Context, intent: Intent): Map<String, Any?> {
    val uris = androidShareUris(intent)
    val files = readSelectedFiles(context, uris)
    val text = intent.getCharSequenceExtra(Intent.EXTRA_TEXT)?.toString()
    return mapOf("text" to text, "files" to files, "skipped" to uris.size - files.size)
}

// The photo picker and share panel return content URIs, not necessarily SAF documents.
internal fun readSelectedFiles(context: Context, uris: List<Uri>) =
    uris.mapIndexedNotNull { index, uri ->
        try {
            require(uri.scheme == ContentResolver.SCHEME_CONTENT)
            readSharedFile(context, uri, index).toMap()
        } catch (_: Exception) {
            // One inaccessible item must not discard the rest of a batch.
            null
        }
    }

private class SharedMetadata(val name: String?, var size: Long?, var modified: Long?) {
    fun inspect(fd: ParcelFileDescriptor) {
        val stat = runCatching { Os.fstat(fd.fileDescriptor) }.getOrNull() ?: return
        if (!OsConstants.S_ISREG(stat.st_mode)) return
        if (size == null) size = stat.st_size
        if (modified == null) {
            val nanos = if (Build.VERSION.SDK_INT >= 27) stat.st_mtim.tv_nsec else 0L
            modified = secondsToMillis(stat.st_mtime)?.plus(nanos / 1_000_000)
        }
    }
}

private fun sharedMetadata(context: Context, uri: Uri, signal: CancellationSignal? = null): SharedMetadata {
    val resolver = context.contentResolver
    var name: String? = null
    var size: Long? = null
    var modified: Long? = null
    // Ask for the default projection first. Many providers reject unknown columns.
    signal?.throwIfCanceled()
    runCatching {
        resolver.query(uri, null, null, null, null, signal)?.use { cursor ->
            if (cursor.moveToFirst()) {
                name = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME).takeIf { it >= 0 }?.let(cursor::getString)
                size = cursor.number(OpenableColumns.SIZE)?.takeIf { it >= 0 }
                modified = cursor.modifiedMillis()
            }
        }
    }
    // An unsupported projection may fall back; cancellation must not.
    signal?.throwIfCanceled()
    if (modified == null) modified = querySharedModificationTime(context, uri, signal)
    signal?.throwIfCanceled()
    return SharedMetadata(name, size, modified)
}

internal fun verifyClipboardSource(
    context: Context,
    uri: Uri,
    fd: ParcelFileDescriptor,
    expectedSize: Long,
    expectedModified: String?,
    signal: CancellationSignal
) {
    val metadata = sharedMetadata(context, uri, signal)
    metadata.inspect(fd)
    val descriptorSize = fd.statSize
    check(metadata.size == expectedSize && (descriptorSize < 0 || descriptorSize == expectedSize) &&
        (expectedModified == null || metadata.modified?.toRfc3339() == expectedModified)) {
        "Clipboard source unavailable or changed"
    }
}

private fun readSharedFile(context: Context, uri: Uri, index: Int): FileInfo {
    val resolver = context.contentResolver
    val metadata = sharedMetadata(context, uri)
    val displayName = metadata.name?.substringAfterLast('/')?.substringAfterLast('\\')
        ?.takeIf { it.isNotBlank() && it != "." && it != ".." && '\u0000' !in it }
        ?: "file-${index + 1}"
    val fileName = if ('.' in displayName) displayName else {
        val extension = MimeTypeMap.getSingleton().getExtensionFromMimeType(resolver.getType(uri))
        if (extension == null) displayName else "$displayName.$extension"
    }

    if (metadata.size == null || metadata.modified == null) {
        val descriptor = runCatching { resolver.openFileDescriptor(uri, "r") }.getOrNull()
        // Some providers support streams but not a separate descriptor for stat.
        descriptor?.use { fd ->
            metadata.inspect(fd)
            if (metadata.size == null) {
                // A pipe with unknown length cannot be announced to a LocalSend peer.
                val cache = File.createTempFile("share-", ".tmp", context.cacheDir)
                try {
                    val length = ParcelFileDescriptor.AutoCloseInputStream(fd).use { input ->
                        cache.outputStream().use { out -> input.copyTo(out) }
                    }
                    return FileInfo(fileName, length, cache.path, metadata.modified?.toRfc3339())
                } catch (e: Exception) {
                    cache.delete()
                    throw e
                }
            }
        }
    }
    return FileInfo(fileName, requireNotNull(metadata.size), uri.toString(), metadata.modified?.toRfc3339())
}

private fun Cursor.number(column: String): Long? = runCatching {
    val index = getColumnIndex(column)
    if (index >= 0 && !isNull(index)) getString(index)?.toLongOrNull() else null
}.getOrNull()

private fun Cursor.modifiedMillis() = sourceModifiedMillis(
    number(DocumentsContract.Document.COLUMN_LAST_MODIFIED),
    number(MediaStore.MediaColumns.DATE_MODIFIED),
)

private fun querySharedModificationTime(context: Context, uri: Uri, signal: CancellationSignal?): Long? {
    fun query(source: Uri, column: String): Long? {
        signal?.throwIfCanceled()
        return runCatching {
            context.contentResolver.query(source, arrayOf(column), null, null, null, signal)?.use { cursor ->
                if (cursor.moveToFirst()) cursor.modifiedMillis() else null
            }
        }.getOrNull()
    }

    // A gallery may omit dates from its default projection. Request each column
    // independently so an unsupported one cannot hide the other.
    query(uri, MediaStore.MediaColumns.DATE_MODIFIED)?.let { return it }
    query(uri, DocumentsContract.Document.COLUMN_LAST_MODIFIED)?.let { return it }
    if (Build.VERSION.SDK_INT < 29) return null
    signal?.throwIfCanceled()
    val mediaUri = runCatching {
        if (DocumentsContract.isDocumentUri(context, uri)) MediaStore.getMediaUri(context, uri) else null
    }.getOrNull() ?: return null
    return query(mediaUri, MediaStore.MediaColumns.DATE_MODIFIED)
}

// The protocol uses RFC 3339, whose four-digit years end at 9999.
private const val MAX_MILLIS = 253_402_300_799_999L

private fun secondsToMillis(seconds: Long?): Long? =
    seconds?.takeIf { it in 1..(MAX_MILLIS / 1000) }?.times(1000)

internal fun sourceModifiedMillis(documentMillis: Long?, mediaSeconds: Long?): Long? {
    return documentMillis?.takeIf { it in 1..MAX_MILLIS }
        ?: secondsToMillis(mediaSeconds)
        // Some gallery providers put milliseconds in date_modified. Only accept
        // these when the value cannot represent seconds on the wire.
        ?: mediaSeconds?.takeIf { it in (MAX_MILLIS / 1000 + 1)..MAX_MILLIS }
}
