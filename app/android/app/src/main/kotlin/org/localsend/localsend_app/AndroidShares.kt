package org.localsend.localsend_app

import android.content.ContentResolver
import android.content.Context
import android.content.Intent
import android.database.Cursor
import android.net.Uri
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

    fun accept(intent: Intent): Boolean {
        if (intent.action != Intent.ACTION_SEND && intent.action != Intent.ACTION_SEND_MULTIPLE) return false
        if (intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY == 0) {
            pending.addLast(intent)
            deliverNext()
        }
        return true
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
        if (reading || listener == null || pending.isEmpty()) return
        val intent = pending.first()
        reading = true
        worker.execute {
            val batch = runCatching { readShare(app, intent) }.getOrElse {
                mapOf("files" to emptyList<Any>(), "skipped" to 1)
            }
            main.post {
                reading = false
                listener?.let {
                    pending.removeFirst()
                    it.success(batch)
                    deliverNext()
                }
            }
        }
    }
}

@Suppress("DEPRECATION")
private fun readShare(context: Context, intent: Intent): Map<String, Any?> {
    val streams = if (intent.action == Intent.ACTION_SEND_MULTIPLE) {
        intent.getParcelableArrayListExtra<Uri>(Intent.EXTRA_STREAM).orEmpty()
    } else {
        listOfNotNull(intent.getParcelableExtra<Uri>(Intent.EXTRA_STREAM))
    }
    val uris = streams.ifEmpty {
        intent.clipData?.let { clip -> (0 until clip.itemCount).mapNotNull { clip.getItemAt(it).uri } }.orEmpty()
    }.distinct()
    val files = uris.mapIndexedNotNull { index, uri ->
        try {
            require(uri.scheme == ContentResolver.SCHEME_CONTENT)
            readSharedFile(context, uri, index).toMap()
        } catch (_: Exception) {
            // A revoked URI must not discard the other items in a multi-file share.
            null
        }
    }
    val text = intent.getCharSequenceExtra(Intent.EXTRA_TEXT)?.toString()
    return mapOf("text" to text, "files" to files, "skipped" to uris.size - files.size)
}

private fun readSharedFile(context: Context, uri: Uri, index: Int): FileInfo {
    val resolver = context.contentResolver
    var name: String? = null
    var size: Long? = null
    var modified: Long? = null
    // A FileProvider, MediaStore and a document provider expose different columns.
    // Request the provider's default projection instead of assuming support for all three.
    runCatching {
        resolver.query(uri, null, null, null, null)?.use { cursor ->
            if (cursor.moveToFirst()) {
                name = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME).takeIf { it >= 0 }?.let(cursor::getString)
                size = cursor.number(OpenableColumns.SIZE)?.takeIf { it >= 0 }
                modified = sourceModifiedMillis(
                    cursor.number(DocumentsContract.Document.COLUMN_LAST_MODIFIED),
                    cursor.number(MediaStore.MediaColumns.DATE_MODIFIED),
                )
            }
        }
    }
    val displayName = name?.substringAfterLast('/')?.substringAfterLast('\\')
        ?.takeIf { it.isNotBlank() && it != "." && it != ".." && '\u0000' !in it }
        ?: "file-${index + 1}"
    val fileName = if ('.' in displayName) displayName else {
        val extension = MimeTypeMap.getSingleton().getExtensionFromMimeType(resolver.getType(uri))
        if (extension == null) displayName else "$displayName.$extension"
    }

    if (size == null || modified == null) {
        requireNotNull(resolver.openFileDescriptor(uri, "r")).use { fd ->
            val stat = runCatching { Os.fstat(fd.fileDescriptor) }.getOrNull()
            if (stat != null && OsConstants.S_ISREG(stat.st_mode)) {
                if (size == null) size = stat.st_size
                if (modified == null) modified = sourceModifiedMillis(null, stat.st_mtime)
            }
            if (size == null) {
                // A pipe with unknown length cannot be announced to a LocalSend peer.
                val cache = File.createTempFile("share-", ".tmp", context.cacheDir)
                try {
                    val length = ParcelFileDescriptor.AutoCloseInputStream(fd).use { input ->
                        cache.outputStream().use { out -> input.copyTo(out) }
                    }
                    return FileInfo(fileName, length, cache.path, modified?.toRfc3339())
                } catch (e: Exception) {
                    cache.delete()
                    throw e
                }
            }
        }
    }
    return FileInfo(fileName, requireNotNull(size), uri.toString(), modified?.toRfc3339())
}

private fun Cursor.number(column: String): Long? {
    val index = getColumnIndex(column)
    return if (index >= 0 && !isNull(index)) getLong(index) else null
}

internal fun sourceModifiedMillis(documentMillis: Long?, mediaSeconds: Long?): Long? {
    return documentMillis?.takeIf { it > 0 }
        ?: mediaSeconds?.takeIf { it in 1..(Long.MAX_VALUE / 1000) }?.times(1000)
}
