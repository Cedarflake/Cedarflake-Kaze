package org.localsend.localsend_app

import android.annotation.SuppressLint
import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.DocumentsContract
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts.OpenMultipleDocuments
import androidx.activity.result.contract.ActivityResultContracts.PickMultipleVisualMedia
import androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

private const val REQUEST_CODE_PICK_DIRECTORY = 1
private const val REQUEST_CODE_PICK_DIRECTORY_PATH = 2
private const val REQUEST_CODE_PICK_FILE = 3
private const val REQUEST_CODE_PICK_MEDIA = 5

/** One picker per Activity, with its pending result and last successful locations.
 * Keeping this instance activity-bound preserves the existing ownership across host switches.
 */
internal class AndroidDocumentPicker(private val activity: Activity) {
    private var pendingResult: MethodChannel.Result? = null
    private val pickerLocations = mutableMapOf<Int, Uri>()
    val isPicking: Boolean get() = pendingResult != null

    fun pick(call: MethodCall, result: MethodChannel.Result) {
        if (pendingResult != null) {
            result.error("BUSY", "Another picker is open", null)
            return
        }
        pendingResult = result
        try {
            when (call.method) {
                "pickFiles" -> openFilePicker(call.argument<String>("mimeType") ?: "*/*")
                "pickVisualMedia" -> openVisualPicker(call.arguments as String)
                else -> openDirectoryPicker(onlyPath = call.method == "pickDirectoryPath")
            }
        } catch (e: RuntimeException) {
            pendingResult = null
            result.error("PICKER_FAILED", e.message, null)
        }
    }

    private fun openDirectoryPicker(onlyPath: Boolean) {
        val request = if (onlyPath) REQUEST_CODE_PICK_DIRECTORY_PATH else REQUEST_CODE_PICK_DIRECTORY
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT_TREE)
        intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        if (onlyPath) intent.addFlags(Intent.FLAG_GRANT_WRITE_URI_PERMISSION or Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            // The storage and Downloads roots cannot be granted as trees on Android 11+.
            // Keep the last successful send and receive locations independent.
            val initial = pickerLocations[request] ?: DocumentsContract.buildDocumentUri(
                "com.android.externalstorage.documents", "primary:${Environment.DIRECTORY_DOCUMENTS}"
            )
            intent.putExtra(DocumentsContract.EXTRA_INITIAL_URI, initial)
        }
        activity.startActivityForResult(intent, request)
    }

    private fun openVisualPicker(source: String) {
        val type = when (source) {
            "albums" -> PickVisualMedia.ImageAndVideo
            "images" -> PickVisualMedia.ImageOnly
            "videos" -> PickVisualMedia.VideoOnly
            else -> error("Unknown media source")
        }
        val request = PickVisualMediaRequest.Builder().setMediaType(type).apply {
            if (source == "albums") setDefaultTab(PickVisualMedia.DefaultTab.AlbumsTab)
        }.build()

        // FlutterActivity exposes onActivityResult, not an ActivityResultRegistry.
        // Let AndroidX select the system picker, its backport or the document picker.
        try {
            val intent = PickMultipleVisualMedia().createIntent(activity, request)
            activity.startActivityForResult(intent, REQUEST_CODE_PICK_MEDIA)
        } catch (e: RuntimeException) {
            // Some vendor ROMs advertise a picker that cannot actually be launched.
            if (e !is ActivityNotFoundException && e !is SecurityException) throw e
            when (source) {
                "images" -> openFilePicker("image/*")
                "videos" -> openFilePicker("video/*")
                else -> openFilePicker("*/*", arrayOf("image/*", "video/*"))
            }
        }
    }

    private fun openFilePicker(mimeType: String, allowedTypes: Array<String>? = null) {
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
            if (allowedTypes != null) putExtra(Intent.EXTRA_MIME_TYPES, allowedTypes)
            type = mimeType
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        activity.startActivityForResult(intent, REQUEST_CODE_PICK_FILE)
    }

    @SuppressLint("WrongConstant")
    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode !in REQUEST_CODE_PICK_DIRECTORY..REQUEST_CODE_PICK_FILE && requestCode != REQUEST_CODE_PICK_MEDIA) return
        val result = pendingResult ?: return
        pendingResult = null
        if (resultCode == Activity.RESULT_CANCELED) {
            result.error("CANCELED", "Canceled", null)
            return
        }

        if (resultCode != Activity.RESULT_OK || data == null) {
            result.error("Error $resultCode", "Failed to access directory or file", null)
            return
        }

        try {
            if (requestCode == REQUEST_CODE_PICK_DIRECTORY || requestCode == REQUEST_CODE_PICK_DIRECTORY_PATH) {
                val uri = requireNotNull(data.data)
                val document = DocumentsContract.buildDocumentUriUsingTree(uri, DocumentsContract.getTreeDocumentId(uri))
                if (requestCode == REQUEST_CODE_PICK_DIRECTORY_PATH) {
                    val flags = data.flags and (Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION)
                    require(flags and Intent.FLAG_GRANT_WRITE_URI_PERMISSION != 0)
                    activity.contentResolver.takePersistableUriPermission(uri, flags)
                }
                pickerLocations[requestCode] = document
                result.success(uri.toString())
                return
            }

            val uris = if (requestCode == REQUEST_CODE_PICK_MEDIA) {
                PickMultipleVisualMedia().parseResult(resultCode, data)
            } else {
                OpenMultipleDocuments().parseResult(resultCode, data)
            }
            require(uris.isNotEmpty())
            result.success(uris.map(Uri::toString))
        } catch (e: RuntimeException) {
            result.error("ACCESS_FAILED", e.message, null)
        }
    }
}
