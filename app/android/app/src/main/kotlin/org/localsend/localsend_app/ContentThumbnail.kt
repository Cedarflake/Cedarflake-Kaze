package org.localsend.localsend_app

import android.content.ContentResolver
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.net.Uri
import android.os.Build
import android.util.Size
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMethodCodec
import java.io.ByteArrayOutputStream
import java.io.IOException

private const val EDGE = 128

internal fun registerContentThumbnails(messenger: BinaryMessenger, channel: String, resolver: ContentResolver) {
    // A serial background queue keeps provider I/O and encoding off the Android UI thread.
    MethodChannel(messenger, channel, StandardMethodCodec.INSTANCE, messenger.makeBackgroundTaskQueue())
        .setMethodCallHandler { call, result ->
            if (call.method != "loadThumbnail") {
                result.notImplemented()
                return@setMethodCallHandler
            }
            val uri = (call.arguments as? String)?.let(Uri::parse)
            if (uri?.scheme != ContentResolver.SCHEME_CONTENT) {
                result.error("INVALID_ARGUMENT", "Expected a content URI", null)
                return@setMethodCallHandler
            }
            val preview = try {
                resolver.readThumbnail(uri)
            } catch (_: IOException) {
                null
            } catch (_: SecurityException) {
                null
            } catch (_: IllegalArgumentException) {
                null
            }
            result.success(preview)
        }
}

private fun ContentResolver.readThumbnail(uri: Uri): ByteArray? {
    val bitmap = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
        loadThumbnail(uri, Size(EDGE, EDGE), null)
    } else {
        val options = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        openInputStream(uri)?.use { BitmapFactory.decodeStream(it, null, options) }
        if (options.outWidth <= 0 || options.outHeight <= 0) return null
        options.inJustDecodeBounds = false
        options.inSampleSize = Integer.highestOneBit(maxOf(options.outWidth, options.outHeight) / EDGE).coerceAtLeast(1)
        openInputStream(uri)?.use { BitmapFactory.decodeStream(it, null, options) } ?: return null
    }

    // Providers may return an oversized preview, especially for panoramic photos.
    val longest = maxOf(bitmap.width, bitmap.height)
    val preview = if (longest > EDGE) {
        Bitmap.createScaledBitmap(bitmap, maxOf(1, bitmap.width * EDGE / longest), maxOf(1, bitmap.height * EDGE / longest), true)
    } else {
        bitmap
    }
    return try {
        val output = ByteArrayOutputStream()
        if (preview.compress(Bitmap.CompressFormat.PNG, 100, output)) output.toByteArray() else null
    } finally {
        if (preview !== bitmap) preview.recycle()
        bitmap.recycle()
    }
}
