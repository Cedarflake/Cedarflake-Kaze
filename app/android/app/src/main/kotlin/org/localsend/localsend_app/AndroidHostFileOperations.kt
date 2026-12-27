package org.localsend.localsend_app

import android.app.DownloadManager
import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.media.MediaScannerConnection
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File

@Suppress("DEPRECATION")
internal fun getDownloadsDirectory(): String {
    if (Build.VERSION.SDK_INT >= 29) {
        return MediaStore.Downloads.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY).toString()
    }
    return Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).absolutePath
}

internal fun handleScanFile(context: Context, call: MethodCall, result: MethodChannel.Result) {
    val path = call.argument<String>("path")
    if (path.isNullOrBlank() || !File(path).isAbsolute) {
        result.error("INVALID_ARGUMENT", "Expected an absolute filesystem path", null)
        return
    }

    try {
        MediaScannerConnection.scanFile(context.applicationContext, arrayOf(path), null) { _, uri ->
            result.success(uri != null)
        }
    } catch (e: Exception) {
        result.error("SCAN_FAILED", e.message ?: "Failed to scan file", null)
    }
}

internal fun openGallery(context: Context) {
    val intent = Intent()
    intent.action = Intent.ACTION_VIEW
    intent.type = "image/*"
    context.startActivity(intent)
}

internal fun openDownloads(context: Context, result: MethodChannel.Result) {
    try {
        context.startActivity(Intent(DownloadManager.ACTION_VIEW_DOWNLOADS))
        result.success(null)
    } catch (_: ActivityNotFoundException) {
        result.error("UNAVAILABLE", "No downloads app available", null)
    }
}
