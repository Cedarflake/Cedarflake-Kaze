package org.localsend.localsend_app

import android.annotation.TargetApi
import android.content.ContentResolver
import android.content.ContentUris
import android.content.ContentValues
import android.net.Uri
import android.os.Environment
import android.provider.MediaStore
import android.provider.MediaStore.MediaColumns
import android.webkit.MimeTypeMap
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMethodCodec
import java.util.Locale

@TargetApi(29)
internal fun registerMediaStore(messenger: BinaryMessenger, channel: String, resolver: ContentResolver, owner: String) {
    MethodChannel(messenger, channel, StandardMethodCodec.INSTANCE, messenger.makeBackgroundTaskQueue())
        .setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "create" -> {
                        val parts = requireNotNull(call.argument<List<String>>("parts"))
                        val gallery = call.argument<Boolean>("gallery") == true
                        result.success(createPendingFile(resolver, parts, gallery))
                    }
                    "publish" -> {
                        val uri = Uri.parse(requireNotNull(call.argument<String>("uri")))
                        require(uri.scheme == ContentResolver.SCHEME_CONTENT && uri.authority == MediaStore.AUTHORITY)
                        val values = ContentValues().apply { put(MediaColumns.IS_PENDING, 0) }
                        check(resolver.update(uri, values, null, null) == 1) { "Could not publish the received file" }
                        result.success(null)
                    }
                    "discardIncomplete" -> {
                        val uri = Uri.parse(requireNotNull(call.argument<String>("uri")))
                        val id = ContentUris.parseId(uri)
                        val volume = MediaStore.VOLUME_EXTERNAL_PRIMARY
                        val collections = listOf(
                            MediaStore.Downloads.getContentUri(volume),
                            MediaStore.Images.Media.getContentUri(volume),
                            MediaStore.Video.Media.getContentUri(volume)
                        )
                        require(id > 0 && collections.any { ContentUris.withAppendedId(it, id) == uri })
                        // Check ownership and pending status in the same operation as deletion.
                        resolver.delete(
                            uri,
                            "${MediaColumns.IS_PENDING} = 1 AND ${MediaColumns.OWNER_PACKAGE_NAME} = ?",
                            arrayOf(owner)
                        )
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            } catch (e: Exception) {
                result.error("STORAGE_ERROR", e.message, null)
            }
        }
}

@TargetApi(29)
private fun createPendingFile(resolver: ContentResolver, parts: List<String>, gallery: Boolean): Map<String, Any> {
    require(parts.isNotEmpty() && parts.all {
        it.isNotEmpty() && it != "." && it != ".." && '/' !in it && '\\' !in it && '\u0000' !in it
    })
    val name = parts.last()
    val extension = name.substringAfterLast('.', "").lowercase(Locale.ROOT)
    val mime = MimeTypeMap.getSingleton().getMimeTypeFromExtension(extension) ?: "application/octet-stream"
    val volume = MediaStore.VOLUME_EXTERNAL_PRIMARY
    val (collection, directory) = when {
        gallery && mime.startsWith("image/") ->
            MediaStore.Images.Media.getContentUri(volume) to Environment.DIRECTORY_PICTURES
        gallery && mime.startsWith("video/") ->
            MediaStore.Video.Media.getContentUri(volume) to Environment.DIRECTORY_MOVIES
        else -> MediaStore.Downloads.getContentUri(volume) to Environment.DIRECTORY_DOWNLOADS
    }
    val values = ContentValues().apply {
        put(MediaColumns.DISPLAY_NAME, name)
        put(MediaColumns.MIME_TYPE, mime)
        put(MediaColumns.RELATIVE_PATH, (listOf(directory) + parts.dropLast(1)).joinToString("/", postfix = "/"))
        put(MediaColumns.IS_PENDING, 1)
    }
    val uri = checkNotNull(resolver.insert(collection, values)) { "Could not create the received file" }
    try {
        checkNotNull(resolver.openFileDescriptor(uri, "w")).use {
            return mapOf("uri" to uri.toString(), "fd" to it.detachFd(), "gallery" to (directory != Environment.DIRECTORY_DOWNLOADS))
        }
    } catch (e: Exception) {
        // Only this newly inserted, still empty row belongs to the failed open.
        runCatching { resolver.delete(uri, null, null) }
        throw e
    }
}
