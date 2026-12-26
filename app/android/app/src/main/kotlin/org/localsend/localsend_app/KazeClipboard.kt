package org.localsend.localsend_app

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.ParcelFileDescriptor
import android.os.PersistableBundle
import androidx.core.content.FileProvider
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileNotFoundException
import java.util.UUID

private const val BATCH_KEY = "com.cedarflake.kaze.clipboardBatch"
private const val LABEL = "Kaze · "

private val Context.inbox get() = File(filesDir, "kaze-clipboard-v1/inbox")

private fun Context.clipboardFile(batch: String, name: String): File {
    require(UUID.fromString(batch).toString() == batch && name.isNotEmpty() && File(name).name == name)
    val directory = File(inbox.canonicalFile, batch)
    val file = File(directory, name)
    require(file.canonicalFile == file && file.isFile)
    return file
}

/** Grants readers access to a single published file, never to the retention index. */
class ClipboardFileProvider : FileProvider() {
    companion object {
        private val readers = mutableMapOf<String, Int>()
        fun openPaths(): Set<String> = synchronized(readers) { readers.keys.toSet() }

        private fun released(path: String) = synchronized(readers) {
            val count = readers.getOrDefault(path, 1)
            if (count <= 1) readers.remove(path) else readers[path] = count - 1
        }
    }

    override fun delete(uri: Uri, selection: String?, selectionArgs: Array<out String>?): Int = 0

    override fun openFile(uri: Uri, mode: String): ParcelFileDescriptor {
        val parts = uri.pathSegments
        if (mode != "r" || parts.size != 3 || parts[0] != "batch") throw FileNotFoundException()
        val file = try {
            requireNotNull(context).clipboardFile(parts[1], parts[2])
        } catch (_: Exception) {
            throw FileNotFoundException()
        }
        val path = file.path
        synchronized(readers) { readers[path] = readers.getOrDefault(path, 0) + 1 }
        try {
            return ParcelFileDescriptor.open(file, ParcelFileDescriptor.MODE_READ_ONLY, Handler(Looper.getMainLooper())) {
                released(path)
            }
        } catch (e: Exception) {
            released(path)
            throw e
        }
    }
}

internal class KazeClipboard(private val app: Context, messenger: BinaryMessenger) : EventChannel.StreamHandler {
    private val manager = app.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
    private val methods = MethodChannel(messenger, "kaze/clipboard")
    private val changes = EventChannel(messenger, "kaze/clipboard/changes")
    private var sink: EventChannel.EventSink? = null
    private val listener = ClipboardManager.OnPrimaryClipChangedListener { sink?.success(null) }

    init {
        changes.setStreamHandler(this)
        methods.setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "writeFiles" -> {
                        val paths = (call.arguments as List<*>).map { it as String }
                        writeFiles(paths)
                        result.success(true)
                    }
                    "protectedPaths" -> result.success(protectedPaths())
                    else -> result.notImplemented()
                }
            } catch (_: Exception) {
                result.error("CLIPBOARD_UNAVAILABLE", null, null)
            }
        }
    }

    private fun writeFiles(paths: List<String>) {
        require(paths.size in 1..64)
        val batch = requireNotNull(File(paths.first()).parentFile).name
        val uris = paths.map { path ->
            val file = app.clipboardFile(batch, File(path).name)
            require(file.path == path)
            FileProvider.getUriForFile(app, "${app.packageName}.clipboard", file)
        }
        val clip = ClipData.newUri(app.contentResolver, LABEL + batch, uris.first())
        for (uri in uris.drop(1)) clip.addItem(ClipData.Item(uri))
        if (Build.VERSION.SDK_INT >= 24) {
            clip.description.extras = PersistableBundle().apply {
                putString(BATCH_KEY, batch)
                putBoolean("android.content.extra.IS_SENSITIVE", true)
            }
        }
        manager.setPrimaryClip(clip)
    }

    // Loss of focus can make a nonempty clipboard appear empty. Defer expiry.
    // The description identifies our own grant without reading other clips.
    private fun protectedPaths(): List<String>? {
        if (KazeEngineHost.owner?.hasWindowFocus() != true) return null
        val paths = ClipboardFileProvider.openPaths().toMutableList()
        val description = manager.primaryClipDescription
        if (description == null && manager.hasPrimaryClip()) return null
        val marker = if (Build.VERSION.SDK_INT >= 24) description?.extras?.getString(BATCH_KEY) else null
        val batch = marker ?: description?.label?.toString()?.takeIf { it.startsWith(LABEL) }?.removePrefix(LABEL)
        if (batch != null && UUID.fromString(batch).toString() == batch) {
            paths.add(File(app.inbox.canonicalFile, batch).path)
        }
        return if (KazeEngineHost.owner?.hasWindowFocus() == true) paths else null
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink) {
        sink = events
        manager.addPrimaryClipChangedListener(listener)
    }

    override fun onCancel(arguments: Any?) {
        manager.removePrimaryClipChangedListener(listener)
        sink = null
    }

    fun close() {
        onCancel(null)
        changes.setStreamHandler(null)
        methods.setMethodCallHandler(null)
    }
}
