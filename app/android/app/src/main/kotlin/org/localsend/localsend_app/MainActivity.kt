// Modified by Cedarflake for Kaze: receive original Android share URIs and filter document picks.
package org.localsend.localsend_app

import android.annotation.SuppressLint
import android.app.Activity
import android.app.ActivityManager
import android.app.DownloadManager
import android.content.ActivityNotFoundException
import android.content.ContentResolver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.database.Cursor
import android.media.MediaScannerConnection
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.provider.DocumentsContract
import android.provider.MediaStore
import android.provider.Settings
import android.util.Log
import android.webkit.MimeTypeMap
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts.OpenMultipleDocuments
import androidx.activity.result.contract.ActivityResultContracts.PickMultipleVisualMedia
import androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia
import androidx.lifecycle.Lifecycle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.android.FlutterActivityLaunchConfigs.BackgroundMode
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.TimeZone


private const val CHANNEL = "org.localsend.localsend_app/localsend"
private const val REQUEST_CODE_PICK_DIRECTORY = 1
private const val REQUEST_CODE_PICK_DIRECTORY_PATH = 2
private const val REQUEST_CODE_PICK_FILE = 3
private const val REQUEST_CODE_LOCAL_NETWORK = 4
private const val REQUEST_CODE_PICK_MEDIA = 5
private const val SHARE_RETURN_TIMEOUT_MS = 1200L

// Not available as a constant in compileSdk 36.
private const val PERMISSION_ACCESS_LOCAL_NETWORK = "android.permission.ACCESS_LOCAL_NETWORK"
private const val API_LEVEL_ANDROID_17 = 37

class MainActivity : FlutterActivity() {
    private var pendingResult: MethodChannel.Result? = null
    private val pickerLocations = mutableMapOf<Int, Uri>()
    private var pendingPermissionResult: MethodChannel.Result? = null
    private var pendingShareReturn: MethodChannel.Result? = null
    private val shareReturnTimeout = Runnable { completeShareReturn() }

    private val shares = AndroidShares()
    private var shareOnlyTask = false

    // A share can arrive on the existing singleTask activity via onNewIntent.
    // Flutter chooses its rendering surface only once, before the first frame.
    override fun getBackgroundMode(): BackgroundMode = BackgroundMode.transparent

    override fun onCreate(savedInstanceState: Bundle?) {
        // Consume before Flutter attaches share_handler, which otherwise copies the
        // streams to the cache and loses their origin and last modification time.
        if (shares.accept(intent)) {
            shareOnlyTask = shares.hasPending
            intent = Intent(this, MainActivity::class.java).setAction(Intent.ACTION_MAIN)
        }
        super.onCreate(savedInstanceState)
        // A cold-start share task is excluded by the manifest before Overview
        // can capture it. A normal launch or a promoted transfer re-enables it.
        updateRecents()
    }

    override fun onNewIntent(intent: Intent) {
        // Do not keep a translucent share tray as a recent-task preview.
        // Reopening Kaze or starting its transfer promotes it back to home.
        val fromHistory = intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0
        if (fromHistory && shareOnlyTask) {
            // A vendor launcher may retain an outdated card after exclusion.
            // Selecting such a card opens the workspace, not the external tray.
            shareOnlyTask = false
            shares.openHome()
            updateRecents()
            super.onNewIntent(Intent(this, MainActivity::class.java).setAction(Intent.ACTION_MAIN))
            return
        }
        if (shares.accept(intent)) {
            if (!fromHistory) {
                shareOnlyTask = true
                updateRecents()
            }
            return
        }
        if (intent.action == Intent.ACTION_MAIN &&
            intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY == 0 &&
            (intent.hasCategory(Intent.CATEGORY_LAUNCHER) || intent.hasCategory(Intent.CATEGORY_LEANBACK_LAUNCHER))
        ) {
            shareOnlyTask = false
            shares.openHome()
            updateRecents()
        }
        super.onNewIntent(intent)
    }

    // Keep the engine and URI grants alive for transfers even after the sheet
    // returns to the gallery. Opening Kaze normally reuses this singleTask.
    @Suppress("DEPRECATION")
    private fun updateRecents() {
        try {
            val manager = getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
            for (task in manager.appTasks) {
                val info = task.taskInfo ?: continue
                val id = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) info.taskId else info.id
                if (id != taskId) continue
                task.setExcludeFromRecents(shareOnlyTask)
                return
            }
        } catch (error: RuntimeException) {
            Log.w("Kaze", "Could not update the current task in Recents", error)
        }
    }

    // moveTaskToBack can return while the translucent window is still on screen.
    private fun completeShareReturn() {
        val result = pendingShareReturn ?: return
        window.decorView.removeCallbacks(shareReturnTimeout)
        pendingShareReturn = null
        result.success(null)
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (!hasFocus && shareOnlyTask) updateRecents()
    }

    override fun onPause() {
        // Reassert exclusion before Overview can take a task snapshot.
        if (shareOnlyTask) updateRecents()
        super.onPause()
    }

    override fun onStop() {
        if (shareOnlyTask) updateRecents()
        super.onStop()
        completeShareReturn()
    }

    override fun onResume() {
        super.onResume()
        updateRecents()
        // The task can be brought back before it reaches onStop.
        completeShareReturn()
    }

    override fun onDestroy() {
        completeShareReturn()
        shares.close()
        super.onDestroy()
    }

    // Overriding the static methods we need from the Java class, as described
    // in the documentation of `FlutterActivity.NewEngineIntentBuilder`
    companion object {
        fun withNewEngine(): NewEngineIntentBuilder {
            return NewEngineIntentBuilder(MainActivity::class.java)
        }

        fun createDefaultIntent(launchContext: Context): Intent {
            return withNewEngine().build(launchContext)
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, "$CHANNEL/shares")
            .setStreamHandler(shares.handler(applicationContext))
        registerContentThumbnails(flutterEngine.dartExecutor.binaryMessenger, "$CHANNEL/thumbnails", applicationContext.contentResolver)
        registerDocumentReader(flutterEngine.dartExecutor.binaryMessenger, "$CHANNEL/documents", applicationContext)
        if (Build.VERSION.SDK_INT >= 29) {
            registerMediaStore(flutterEngine.dartExecutor.binaryMessenger, "$CHANNEL/media", contentResolver, packageName)
        }
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "hasPendingShare" -> result.success(shares.hasPending)
                "promoteFromShare" -> {
                    shares.promoteToHome()
                    shareOnlyTask = shares.hasPending
                    updateRecents()
                    result.success(null)
                }
                "backgroundTransfer" -> {
                    if (lifecycle.currentState.isAtLeast(Lifecycle.State.STARTED)) moveTaskToBack(true)
                    result.success(null)
                }
                "returnFromShare" -> {
                    if (shares.canReturnToSource && pendingShareReturn == null &&
                        lifecycle.currentState.isAtLeast(Lifecycle.State.STARTED) && moveTaskToBack(true)
                    ) {
                        pendingShareReturn = result
                        // A secondary display may keep the activity resumed after
                        // the task moves back. Don't leave that window transparent.
                        window.decorView.postDelayed(shareReturnTimeout, SHARE_RETURN_TIMEOUT_MS)
                    } else {
                        result.success(null)
                    }
                }

                "pickDirectory", "pickDirectoryPath", "pickFiles", "pickVisualMedia" -> {
                    if (pendingResult != null) {
                        result.error("BUSY", "Another picker is open", null)
                        return@setMethodCallHandler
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

                "createDirectory" -> handleCreateDirectory(call, result)

                "getFileDescriptor" -> handleGetFileDescriptor(call, result)

                "createFile" -> handleCreateFile(call, result)

                "openFileForWriting" -> handleOpenFileForWriting(call, result)

                "scanFile" -> handleScanFile(call, result)

                "openContentUri" -> {
                    openUri(context, call.argument<String>("uri")!!)
                    result.success(null)
                }

                "openGallery" -> {
                    openGallery()
                    result.success(null)
                }

                "isAnimationsEnabled" -> {
                    result.success(isAnimationsEnabled())
                }

                "getDownloadsDirectory" -> {
                    result.success(getDownloadsDirectory())
                }
                "openDownloads" -> {
                    try {
                        startActivity(Intent(DownloadManager.ACTION_VIEW_DOWNLOADS))
                        result.success(null)
                    } catch (_: ActivityNotFoundException) {
                        result.error("UNAVAILABLE", "No downloads app available", null)
                    }
                }

                "requestLocalNetworkPermission" -> {
                    if (hasLocalNetworkPermission()) {
                        result.success(true)
                    } else {
                        pendingPermissionResult = result
                        requestPermissions(arrayOf(PERMISSION_ACCESS_LOCAL_NETWORK), REQUEST_CODE_LOCAL_NETWORK)
                    }
                }

                else -> result.notImplemented()
            }
        }
    }

    /// Android 17+ gates local network access behind a runtime permission; older versions grant it implicitly.
    private fun hasLocalNetworkPermission(): Boolean {
        if (Build.VERSION.SDK_INT < API_LEVEL_ANDROID_17) {
            return true
        }
        return checkSelfPermission(PERMISSION_ACCESS_LOCAL_NETWORK) == PackageManager.PERMISSION_GRANTED
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == REQUEST_CODE_LOCAL_NETWORK) {
            pendingPermissionResult?.success(grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED)
            pendingPermissionResult = null
        }
    }

    @Suppress("DEPRECATION")
    private fun getDownloadsDirectory(): String {
        if (Build.VERSION.SDK_INT >= 29) {
            return MediaStore.Downloads.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY).toString()
        }
        return Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).absolutePath
    }

    private fun isAnimationsEnabled() : Boolean {
        return Settings.Global.getFloat(this.getContentResolver(),
            Settings.Global.ANIMATOR_DURATION_SCALE, 1.0f) != 0.0f;
    }

    private fun handleScanFile(call: MethodCall, result: MethodChannel.Result) {
        val path = call.argument<String>("path")
        if (path.isNullOrBlank() || !File(path).isAbsolute) {
            result.error("INVALID_ARGUMENT", "Expected an absolute filesystem path", null)
            return
        }

        try {
            MediaScannerConnection.scanFile(applicationContext, arrayOf(path), null) { _, uri ->
                result.success(uri != null)
            }
        } catch (e: Exception) {
            result.error("SCAN_FAILED", e.message ?: "Failed to scan file", null)
        }
    }

    private fun handleGetFileDescriptor(call: MethodCall, result: MethodChannel.Result) {
        val uriString = call.argument<String>("uri")
        if (uriString == null) {
            result.error("INVALID_ARGUMENT", "Missing content URI", null)
            return
        }

        val uri = Uri.parse(uriString)
        if (uri.scheme != ContentResolver.SCHEME_CONTENT) {
            result.error("INVALID_ARGUMENT", "Expected a content:// URI", null)
            return
        }

        try {
            val parcelFileDescriptor = contentResolver.openFileDescriptor(uri, "r")
            if (parcelFileDescriptor == null) {
                result.error("OPEN_FAILED", "The content provider did not return a file descriptor", null)
                return
            }

            // Ownership of the detached descriptor is transferred to the caller. It must be
            // closed by Rust (or whichever native consumer receives it) after use.
            parcelFileDescriptor.use {
                result.success(it.detachFd())
            }
        } catch (e: SecurityException) {
            result.error("PERMISSION_DENIED", e.message ?: "Permission denied for content URI", null)
        } catch (e: Exception) {
            result.error("OPEN_FAILED", e.message ?: "Failed to open content URI", null)
        }
    }

    /// Creates a new file inside a SAF directory and opens it for writing.
    ///
    /// Returns the URI of the created document (Android may rename the file on
    /// collisions) and an owned writable file descriptor. The descriptor must be
    /// closed by the native consumer it is passed to.
    private fun handleCreateFile(call: MethodCall, result: MethodChannel.Result) {
        val parentUriString = call.argument<String>("parentUri")
        val fileName = call.argument<String>("fileName")
        if (parentUriString == null || fileName == null) {
            result.error("INVALID_ARGUMENT", "Missing parentUri or fileName", null)
            return
        }

        try {
            val parentUri = Uri.parse(parentUriString)

            // A pure tree URI (content://…/tree/X) must be converted to its
            // document form before it can be used as a parent document.
            val segments = parentUri.pathSegments
            val parentDocumentUri = if (segments.size == 2 && segments[0] == "tree") {
                DocumentsContract.buildDocumentUriUsingTree(
                    parentUri,
                    DocumentsContract.getTreeDocumentId(parentUri)
                )
            } else {
                parentUri
            }

            // Providers append an extension when the MIME type does not match the one Android maps the
            // file's extension to (e.g. "test.conf" as text/plain becomes "test.conf.txt"), so derive it
            // from the same map. application/octet-stream keeps the name as-is for unknown extensions.
            val extension = fileName.substringAfterLast('.', "").lowercase(Locale.ROOT)
            val mimeType = MimeTypeMap.getSingleton().getMimeTypeFromExtension(extension)
                ?: "application/octet-stream"

            val documentUri =
                DocumentsContract.createDocument(contentResolver, parentDocumentUri, mimeType, fileName)
            if (documentUri == null) {
                result.error("CREATE_FAILED", "Could not create $fileName in $parentUriString", null)
                return
            }

            // "wt" is write + truncate: the document is new, unless the provider
            // handed out an existing one instead of creating a second document.
            val parcelFileDescriptor = contentResolver.openFileDescriptor(documentUri, "wt")
            if (parcelFileDescriptor == null) {
                result.error("OPEN_FAILED", "The content provider did not return a file descriptor", null)
                return
            }

            parcelFileDescriptor.use {
                result.success(
                    mapOf(
                        "uri" to documentUri.toString(),
                        "fd" to it.detachFd(),
                    )
                )
            }
        } catch (e: SecurityException) {
            result.error("PERMISSION_DENIED", e.message ?: "Permission denied for content URI", null)
        } catch (e: Exception) {
            result.error("CREATE_FAILED", e.message ?: "Failed to create file", null)
        }
    }

    /// Opens an existing document created by [handleCreateFile] for writing,
    /// discarding its current content.
    ///
    /// Used to write a file again after a failed attempt, so that it keeps its
    /// name instead of being created a second time under a numbered one.
    ///
    /// Returns an owned writable file descriptor. It stays open after this call
    /// and must be closed by the native consumer it is passed to.
    private fun handleOpenFileForWriting(call: MethodCall, result: MethodChannel.Result) {
        val uriString = call.argument<String>("uri")
        if (uriString == null) {
            result.error("INVALID_ARGUMENT", "Missing content URI", null)
            return
        }

        val uri = Uri.parse(uriString)
        if (uri.scheme != ContentResolver.SCHEME_CONTENT) {
            result.error("INVALID_ARGUMENT", "Expected a content:// URI", null)
            return
        }

        try {
            // "wt" is write + truncate. A document provider may ignore the
            // truncation, so the writer additionally shortens the file itself.
            val parcelFileDescriptor = contentResolver.openFileDescriptor(uri, "wt")
            if (parcelFileDescriptor == null) {
                result.error("OPEN_FAILED", "The content provider did not return a file descriptor", null)
                return
            }

            parcelFileDescriptor.use {
                result.success(it.detachFd())
            }
        } catch (e: SecurityException) {
            result.error("PERMISSION_DENIED", e.message ?: "Permission denied for content URI", null)
        } catch (e: Exception) {
            result.error("OPEN_FAILED", e.message ?: "Failed to open content URI", null)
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
        startActivityForResult(intent, request)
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
            val intent = PickMultipleVisualMedia().createIntent(this, request)
            startActivityForResult(intent, REQUEST_CODE_PICK_MEDIA)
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
        startActivityForResult(intent, REQUEST_CODE_PICK_FILE)
    }

    @SuppressLint("WrongConstant")
    @Override
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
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
                    contentResolver.takePersistableUriPermission(uri, flags)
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

    @SuppressLint("WrongConstant")
    private fun handleCreateDirectory(call: MethodCall, result: MethodChannel.Result) {
        val documentUri = Uri.parse(call.argument<String>("documentUri")!!)
        val directoryName = call.argument<String>("directoryName")!!

        if (folderExists(documentUri, directoryName)) {
            result.success(null)
            return
        }

        DocumentsContract.createDocument(
            context.contentResolver, documentUri, DocumentsContract.Document.MIME_TYPE_DIR,
            directoryName
        )

        result.success(null)
    }

    private fun folderExists(documentUri: Uri, folderName: String): Boolean {
        var cursor: Cursor? = null
        try {
            val childrenUri = DocumentsContract.buildChildDocumentsUriUsingTree(documentUri, DocumentsContract.getDocumentId(documentUri))
            cursor = contentResolver.query(
                childrenUri,
                arrayOf(
                    DocumentsContract.Document.COLUMN_DISPLAY_NAME,
                    DocumentsContract.Document.COLUMN_MIME_TYPE
                ),
                null,
                null,
                null,
            )

            if (cursor != null) {
                while (cursor.moveToNext()) {
                    val displayName = cursor.getString(0)
                    val mimeType = cursor.getString(1)

                    if (folderName == displayName && DocumentsContract.Document.MIME_TYPE_DIR == mimeType) {
                        return true
                    }
                }
            }
        } finally {
            cursor?.close()
        }
        return false
    }

    private fun openGallery() {
        val intent = Intent()
        intent.action = Intent.ACTION_VIEW
        intent.type = "image/*"
        startActivity(intent)
    }
}

data class FileInfo(
    val name: String,
    val size: Long,
    val uri: String,
    val lastModified: String?
) {
    fun toMap(): Map<String, Any?> {
        return mapOf(
            "name" to name,
            "size" to size,
            "uri" to uri,
            "lastModified" to lastModified
        )
    }
}

/// Formats milliseconds since epoch as an RFC 3339 string in UTC.
internal fun Long.toRfc3339(): String {
    val format = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US)
    format.timeZone = TimeZone.getTimeZone("UTC")
    return format.format(Date(this))
}
