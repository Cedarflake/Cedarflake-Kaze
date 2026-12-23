// Modified by Cedarflake for Kaze: read user-picked documents on a serial worker.
package org.localsend.localsend_app

import android.content.ContentResolver
import android.content.Context
import android.database.Cursor
import android.net.Uri
import android.provider.DocumentsContract
import android.util.Log
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMethodCodec

const val MIME_TYPE_DIR = "vnd.android.document/directory"

internal fun registerDocumentReader(messenger: BinaryMessenger, channel: String, app: Context) {
    MethodChannel(messenger, channel, StandardMethodCodec.INSTANCE, messenger.makeBackgroundTaskQueue())
        .setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "readDirectory" -> {
                        val tree = Uri.parse(call.arguments as String)
                        require(tree.scheme == ContentResolver.SCHEME_CONTENT && DocumentsContract.isTreeUri(tree))
                        result.success(readDirectory(app, tree))
                    }
                    "readFiles" -> {
                        val files = (call.arguments as List<*>).map {
                            val uri = Uri.parse(it as String)
                            require(uri.scheme == ContentResolver.SCHEME_CONTENT)
                            requireNotNull(FastDocumentFile.fromDocumentUri(app, uri)).toFileMap()
                        }
                        result.success(files)
                    }
                    else -> result.notImplemented()
                }
            } catch (e: Exception) {
                result.error("ACCESS_FAILED", e.message, null)
            }
        }
}

private fun FastDocumentFile.toFileMap(path: String = name) =
    FileInfo(path, size, uri.toString(), lastModified?.toRfc3339()).toMap()

private fun FastDocumentFile.pathSegment(): String {
    require(name.isNotEmpty() && name != "." && name != ".." && '/' !in name && '\\' !in name && '\u0000' !in name)
    return name
}

private fun readDirectory(context: Context, uri: Uri): List<Map<String, Any?>> {
    // Document IDs can be opaque. Only the display names along the selected
    // tree describe the folder structure visible to the user.
    val pending = ArrayDeque<Pair<FastDocumentFile, String>>()
    val seen = mutableSetOf<Uri>()
    val files = mutableListOf<Map<String, Any?>>()
    val root = FastDocumentFile.fromTreeUri(context, uri)
    pending.add(root to root.pathSegment())
    while (pending.isNotEmpty()) {
        val (directory, path) = pending.removeLast()
        if (!seen.add(directory.uri)) continue
        for (file in directory.listFiles()) {
            val relative = "$path/${file.pathSegment()}"
            if (file.isDirectory) pending.add(file to relative)
            else if (file.isFile) files.add(file.toFileMap(relative))
        }
    }
    return files
}

/**
 * Similar to AndroidX/DocumentFile, but faster by querying all fields at once.
 */
class FastDocumentFile(
    private val context: Context,
    private val mime: String,
    val uri: Uri,
    val name: String,
    val size: Long,
    val lastModified: Long?,
) {
    val isDirectory: Boolean = mime == MIME_TYPE_DIR
    val isFile: Boolean = !isDirectory && mime.isNotBlank()

    fun listFiles(): List<FastDocumentFile> {
        val resolver: ContentResolver = context.contentResolver
        val childrenUri = DocumentsContract.buildChildDocumentsUriUsingTree(
            uri,
            DocumentsContract.getDocumentId(uri)
        )

        val results = mutableListOf<FastDocumentFile>()

        resolver.query(
            childrenUri,
            arrayOf(
                DocumentsContract.Document.COLUMN_MIME_TYPE,
                DocumentsContract.Document.COLUMN_DOCUMENT_ID,
                DocumentsContract.Document.COLUMN_DISPLAY_NAME,
                DocumentsContract.Document.COLUMN_SIZE,
                DocumentsContract.Document.COLUMN_LAST_MODIFIED,
            ),
            null,
            null,
            null
        ).use { cursor ->
            requireNotNull(cursor)
            while (cursor.moveToNext()) {
                results.add(
                    FastDocumentFile(
                        context = context,
                        mime = cursor.getString(0),
                        uri = DocumentsContract.buildDocumentUriUsingTree(
                            uri,
                            cursor.getString(1)
                        ),
                        name = cursor.getString(2),
                        size = cursor.getLong(3),
                        lastModified = readLastModified(cursor, 4)
                    )
                )
            }
        }
        return results
    }

    companion object {
        const val TAG = "FastDocumentFile"

        /**
         * Treats null, 0 (File.lastModified() errors) and negative sentinels as unknown.
         */
        private fun readLastModified(cursor: Cursor, columnIndex: Int): Long? {
            if (cursor.isNull(columnIndex)) {
                return null
            }
            return cursor.getLong(columnIndex).takeIf { it > 0L }
        }

        /**
         * Create a FastDocumentFile from a tree Uri.
         */
        fun fromTreeUri(context: Context, treeUri: Uri): FastDocumentFile {
            val root = DocumentsContract.buildDocumentUriUsingTree(treeUri, DocumentsContract.getTreeDocumentId(treeUri))
            return requireNotNull(fromDocumentUri(context, root)).also { require(it.isDirectory) }
        }

        fun fromDocumentUri(context: Context, documentUri: Uri): FastDocumentFile? {
            var cursor: Cursor? = null
            try {
                cursor = context.contentResolver.query(
                    documentUri,
                    arrayOf(
                        DocumentsContract.Document.COLUMN_MIME_TYPE,
                        DocumentsContract.Document.COLUMN_DISPLAY_NAME,
                        DocumentsContract.Document.COLUMN_SIZE,
                        DocumentsContract.Document.COLUMN_LAST_MODIFIED,
                    ),
                    null,
                    null,
                    null
                )

                return if (cursor != null && cursor.moveToFirst()) {
                    FastDocumentFile(
                        context = context,
                        mime = cursor.getString(0),
                        uri = documentUri,
                        name = cursor.getString(1),
                        size = cursor.getLong(2),
                        lastModified = readLastModified(cursor, 3),
                    )
                } else {
                    null
                }
            } catch (e: Exception) {
                Log.w(TAG, "Error: $e")
                return null
            } finally {
                try {
                    cursor?.close()
                } catch (_: Exception) {}
            }
        }
    }
}
