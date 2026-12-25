// Modified by Cedarflake for Kaze: receive original Android share URIs and filter document picks.
package org.localsend.localsend_app

import android.annotation.SuppressLint
import android.app.Activity
import android.app.ActivityManager
import android.app.UiModeManager
import android.app.DownloadManager
import android.content.ActivityNotFoundException
import android.content.ClipData
import android.content.ContentResolver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.database.Cursor
import android.media.MediaScannerConnection
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.os.Handler
import android.os.Looper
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
private const val ENGINE_LIFECYCLE_CHANNEL = "org.localsend.localsend_app/engine_lifecycle"
private const val REQUEST_CODE_PICK_DIRECTORY = 1
private const val REQUEST_CODE_PICK_DIRECTORY_PATH = 2
private const val REQUEST_CODE_PICK_FILE = 3
private const val REQUEST_CODE_LOCAL_NETWORK = 4
private const val REQUEST_CODE_PICK_MEDIA = 5
private const val SHARE_RETURN_TIMEOUT_MS = 1200L
private const val SHARE_PROMOTION_TIMEOUT_MS = 5000L
// Dart has four seconds to retire its network workers, including file cleanup.
// Leave time for the platform response before abandoning an unresponsive engine.
private const val ENGINE_RELEASE_TIMEOUT_MS = 5000L

// Not available as a constant in compileSdk 36.
private const val PERMISSION_ACCESS_LOCAL_NETWORK = "android.permission.ACCESS_LOCAL_NETWORK"
private const val API_LEVEL_ANDROID_17 = 37

// Both hosts display a single Dart session. A host change must not restart
// discovery, the selection provider, or an already running transfer.
private data class SharePromotion(val source: MainActivity, val result: MethodChannel.Result)

private object KazeEngineHost {
    var pendingPromotion: SharePromotion? = null
    val handler = Handler(Looper.getMainLooper())
    var engine: FlutterEngine? = null
    var shares = AndroidShares()
    var owner: MainActivity? = null
    var eventChannelInstalled = false
    var promoting = false
    val retainedShareHosts = linkedSetOf<MainActivity>()
    private val retiringEngines = linkedSetOf<FlutterEngine>()
    private val retirementWaiters = mutableListOf<Pair<FlutterEngine, MethodChannel.Result>>()

    // A new engine may initialize concurrently with retirement, but must not
    // bind its server/discovery sockets until the old Dart workers have stopped.
    // Do not block the Android main thread while waiting for a Dart response.
    fun awaitPreviousRetirements(caller: FlutterEngine, result: MethodChannel.Result) {
        if (caller !== engine) {
            result.error("ENGINE_RETIRED", "Engine is being retired", null)
        } else if (retiringEngines.isEmpty()) {
            result.success(null)
        } else {
            retirementWaiters.add(caller to result)
        }
    }

    private fun retirementComplete(retired: FlutterEngine) {
        retiringEngines.remove(retired)
        if (retiringEngines.isNotEmpty()) return
        val waiters = retirementWaiters.toList()
        retirementWaiters.clear()
        for ((caller, result) in waiters) {
            if (caller === engine) result.success(null)
        }
    }

    fun obtain(context: Context): FlutterEngine =
        engine ?: FlutterEngine(context.applicationContext).also { engine = it }

    fun release() {
        pendingPromotion?.result?.error("SHARE_PROMOTION_FAILED", "Workspace closed during share handoff", null)
        pendingPromotion = null
        // Retire this specific engine before asking Dart to stop. A new Activity
        // may open while shutdown is in flight; it must obtain a fresh engine,
        // and the old callback must never touch the new host's state.
        val retiringEngine = engine
        engine = null
        shares.close()
        shares = AndroidShares()
        owner = null
        eventChannelInstalled = false
        promoting = false
        retainedShareHosts.clear()
        if (retiringEngine == null) return
        retirementWaiters.removeAll { it.first === retiringEngine }
        retiringEngines.add(retiringEngine)

        var destroyed = false
        val destroyRetiredEngine = Runnable {
            if (!destroyed) {
                destroyed = true
                try {
                    retiringEngine.destroy()
                } finally {
                    retirementComplete(retiringEngine)
                }
            }
        }
        fun complete() {
            handler.removeCallbacks(destroyRetiredEngine)
            handler.post(destroyRetiredEngine)
        }
        handler.postDelayed(destroyRetiredEngine, ENGINE_RELEASE_TIMEOUT_MS)
        try {
            MethodChannel(retiringEngine.dartExecutor.binaryMessenger, ENGINE_LIFECYCLE_CHANNEL)
                .invokeMethod("disposeNetwork", null, object : MethodChannel.Result {
                    override fun success(result: Any?) = complete()
                    override fun error(code: String, message: String?, details: Any?) {
                        Log.w("Kaze", "Network disposal failed: $code $message")
                        complete()
                    }
                    override fun notImplemented() = complete()
                })
        } catch (e: Exception) {
            Log.w("Kaze", "Could not request network disposal", e)
            complete()
        }
    }
}

open class MainActivity : FlutterActivity() {
    private var pendingResult: MethodChannel.Result? = null
    private val pickerLocations = mutableMapOf<Int, Uri>()
    private var pendingPermissionResult: MethodChannel.Result? = null
    private var pendingShareReturn: MethodChannel.Result? = null
    private val shareReturnTimeout = Runnable { completeShareReturn() }

    protected open val isShareHost = false
    private val shares get() = KazeEngineHost.shares
    private val grantedShareUris = linkedSetOf<Uri>()
    private var detachedFromEngine = false
    private var recreateRequested = false
    private var shareSendRequested = false
    private var closingShare = false
    private var shareWasTopResumed = false
    private var promotedEntry = false

    override fun provideFlutterEngine(context: Context): FlutterEngine = KazeEngineHost.obtain(context)
    override fun shouldDestroyEngineWithHost(): Boolean = false
    override fun getBackgroundMode(): BackgroundMode = BackgroundMode.transparent

    private fun isShareIntent(intent: Intent) =
        intent.action == Intent.ACTION_SEND || intent.action == Intent.ACTION_SEND_MULTIPLE

    private fun isHistory(intent: Intent) = intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0

    private fun acceptShare(intent: Intent): Boolean {
        if (!isShareIntent(intent) || isHistory(intent)) return false
        if (intent.flags and Intent.FLAG_GRANT_READ_URI_PERMISSION != 0) {
            grantedShareUris.addAll(androidShareUris(intent).filter { it.scheme == ContentResolver.SCHEME_CONTENT })
        }
        return shares.accept(intent)
    }

    private fun cleanIntent() = Intent(this, javaClass).setAction(Intent.ACTION_MAIN)

    override fun onCreate(savedInstanceState: Bundle?) {
        val incoming = intent
        val validShare = isShareHost && acceptShare(incoming)
        if (isShareHost) {
            // Never give the original URI intent to share_handler.
            intent = cleanIntent()
        } else if (isShareIntent(incoming) && !isHistory(incoming)) {
            // Compatibility with a previously pinned explicit share target.
            startActivity(Intent(incoming).setClass(this, ShareActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS))
            intent = cleanIntent()
        } else {
            promotedEntry = KazeEngineHost.promoting
            if (!promotedEntry && KazeEngineHost.engine != null) shares.openHome()
        }
        super.onCreate(savedInstanceState)
        if (isShareHost) {
            if (ownsTransientTask()) {
                if (Build.VERSION.SDK_INT >= 33) setRecentsScreenshotEnabled(false)
                updateRecents()
            }
            if (!validShare && !isChangingConfigurations) finishTransientShare()
            else if (validShare && (getSystemService(Context.UI_MODE_SERVICE) as UiModeManager).currentModeType == Configuration.UI_MODE_TYPE_TELEVISION) {
                // The TV route uses the ordinary workspace, not a phone tray.
                runCatching { launchWorkspace(allowPending = true) }.onFailure { Log.w("Kaze", "Could not open TV share workspace", it) }
            }
        } else {
            updateRecents()
        }
    }

    override fun onNewIntent(intent: Intent) {
        if (isShareHost) {
            if (acceptShare(intent)) {
                // Keep a committed send reserved until its grants reach home.
            } else if (isHistory(intent) && !shareSendRequested) {
                shares.openHome()
                finishTransientShare()
            }
            return
        }
        if (isShareIntent(intent) && !isHistory(intent)) {
            startActivity(Intent(intent).setClass(this, ShareActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS))
            return
        }
        promotedEntry = KazeEngineHost.promoting
        if (!promotedEntry && (intent.action == Intent.ACTION_MAIN || isHistory(intent))) shares.openHome()
        super.onNewIntent(intent)
        if (detachedFromEngine) reattachWorkspace()
        else if (promotedEntry) completePromotion()
    }

    private fun reattachWorkspace() {
        if (recreateRequested || isFinishing) return
        recreateRequested = true
        recreate()
    }

    // A source application can own the task even when its original Activity
    // has finished. Verify the root identity before removing any task.
    @Suppress("DEPRECATION")
    private fun ownsTransientTask(): Boolean {
        if (!isShareHost || !isTaskRoot) return false
        return runCatching {
            val manager = getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
            manager.appTasks.any { task ->
                val info = task.taskInfo ?: return@any false
                val id = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) info.taskId else info.id
                id == taskId && info.baseIntent.component?.packageName == packageName
            }
        }.getOrDefault(false)
    }

    private fun finishTransientShare() {
        if (!isShareHost || closingShare || isFinishing) return
        closingShare = true
        if (ownsTransientTask()) finishAndRemoveTask() else finish()
    }

    private fun promoteShare(result: MethodChannel.Result) {
        if (!isShareHost) {
            shares.promoteToHome()
            result.success(null)
            return
        }
        if (shares.hasPending || KazeEngineHost.pendingPromotion != null) {
            result.error("SHARE_PROMOTION_BUSY", "The share workspace is not ready", null)
            return
        }
        val request = SharePromotion(this, result)
        KazeEngineHost.pendingPromotion = request
        try {
            launchWorkspace()
            KazeEngineHost.handler.postDelayed({
                if (KazeEngineHost.pendingPromotion === request) {
                    KazeEngineHost.pendingPromotion = null
                    result.error("SHARE_PROMOTION_TIMEOUT", "Timed out opening the transfer workspace", null)
                }
            }, SHARE_PROMOTION_TIMEOUT_MS)
        } catch (e: RuntimeException) {
            KazeEngineHost.pendingPromotion = null
            result.error("SHARE_PROMOTION_FAILED", e.message, null)
        }
    }

    private fun launchWorkspace(allowPending: Boolean = false) {
        check(allowPending || !shares.hasPending)
        // Forward the original temporary read grants to the ordinary task
        // before removing the share Activity that owns them.
        val launch = Intent(this, MainActivity::class.java)
            .setAction(Intent.ACTION_MAIN)
            .addCategory(Intent.CATEGORY_LAUNCHER)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP or Intent.FLAG_ACTIVITY_SINGLE_TOP)
        val uris = (grantedShareUris + KazeEngineHost.retainedShareHosts.flatMap { it.grantedShareUris }).distinct()
        if (uris.isNotEmpty()) {
            val clip = ClipData.newRawUri("Kaze shared files", uris.first())
            for (uri in uris.drop(1)) clip.addItem(ClipData.Item(uri))
            launch.clipData = clip
            launch.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        KazeEngineHost.promoting = true
        try {
            startActivity(launch)
            shares.promoteToHome()
            // The new workspace's engine attachment removes this host only
            // after it has received the forwarded URI grants.
        } catch (e: RuntimeException) {
            KazeEngineHost.promoting = false
            throw e
        }
    }

    private fun completePromotion() {
        KazeEngineHost.promoting = false
        val retained = KazeEngineHost.retainedShareHosts.toList()
        KazeEngineHost.retainedShareHosts.clear()
        retained.forEach { it.finishTransientShare() }
    }

    // Wait for the original Activity to be destroyed as well as the new host
    // to resume. Until then Dart must not start hashing or uploading the share.
    private fun completePromotionRequestWhenReady() {
        val request = KazeEngineHost.pendingPromotion ?: return
        if (isShareHost || KazeEngineHost.owner !== this || detachedFromEngine ||
            KazeEngineHost.promoting || isFinishing || !request.source.isDestroyed ||
            !lifecycle.currentState.isAtLeast(Lifecycle.State.RESUMED)
        ) return
        KazeEngineHost.pendingPromotion = null
        request.result.success(null)
    }

    // Only affect a Kaze-owned root task. Do not exclude the gallery task.
    @Suppress("DEPRECATION")
    private fun updateRecents() {
        try {
            val manager = getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
            for (task in manager.appTasks) {
                val info = task.taskInfo ?: continue
                val id = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) info.taskId else info.id
                if (id != taskId) continue
                task.setExcludeFromRecents(isShareHost)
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

    private fun dismissInactiveUnsentShare(requireIndependentTask: Boolean = false) {
        if (!isShareHost || KazeEngineHost.owner !== this || shareSendRequested ||
            KazeEngineHost.promoting || closingShare || isFinishing || isChangingConfigurations ||
            pendingResult != null || pendingPermissionResult != null
        ) return
        // A share embedded in the source task has no separate Recents card.
        if (requireIndependentTask && !ownsTransientTask()) return
        shares.openHome()
        finishTransientShare()
    }

    override fun onTopResumedActivityChanged(isTopResumedActivity: Boolean) {
        super.onTopResumedActivityChanged(isTopResumedActivity)
        if (!isShareHost) return
        val wasTopResumed = shareWasTopResumed
        shareWasTopResumed = isTopResumedActivity
        // On Android 10+, Overview may cache the foreground task before onStop.
        // Losing top-resumed status is earlier, unlike general window focus loss
        // (e.g. opening the notification shade). Never interrupt a committed send.
        if (wasTopResumed && !isTopResumedActivity) {
            dismissInactiveUnsentShare(requireIndependentTask = true)
        }
    }

    override fun onUserLeaveHint() {
        super.onUserLeaveHint()
        // Fallback for devices without the top-resumed callback.
        dismissInactiveUnsentShare()
    }

    override fun onStop() {
        super.onStop()
        completeShareReturn()
        // Some launchers skip the previous callbacks.
        dismissInactiveUnsentShare()
    }

    override fun onResume() {
        super.onResume()
        if (!isShareHost) {
            if (detachedFromEngine) {
                if (!promotedEntry && !KazeEngineHost.promoting) shares.openHome()
                reattachWorkspace()
            } else {
                updateRecents()
            }
        } else if (detachedFromEngine) {
            if (this in KazeEngineHost.retainedShareHosts) {
                // A user selected an old transient window with an in-flight
                // grant. Hand it to the workspace instead of revoking it.
                shares.openHome()
                runCatching { launchWorkspace(allowPending = true) }.onFailure { Log.w("Kaze", "Could not restore share workspace", it) }
            } else {
                finishTransientShare()
            }
        }
        completeShareReturn()
        if (!isShareHost) KazeEngineHost.handler.post { completePromotionRequestWhenReady() }
    }

    override fun detachFromFlutterEngine() {
        detachedFromEngine = true
        super.detachFromFlutterEngine()
    }

    override fun onDestroy() {
        completeShareReturn()
        val wasOwner = KazeEngineHost.owner === this
        val release = wasOwner && !isShareHost && isFinishing && !isChangingConfigurations && !KazeEngineHost.promoting && KazeEngineHost.retainedShareHosts.isEmpty()
        super.onDestroy()
        KazeEngineHost.retainedShareHosts.remove(this)
        if (wasOwner && KazeEngineHost.owner === this) KazeEngineHost.owner = null
        if (release) KazeEngineHost.release()
        else if (isShareHost) KazeEngineHost.handler.post {
            KazeEngineHost.owner?.completePromotionRequestWhenReady()
        }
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
        val previous = KazeEngineHost.owner
        KazeEngineHost.owner = this
        detachedFromEngine = false
        if (!KazeEngineHost.eventChannelInstalled) {
            MethodChannel(flutterEngine.dartExecutor.binaryMessenger, ENGINE_LIFECYCLE_CHANNEL)
                .setMethodCallHandler { call, result ->
                    if (call.method == "awaitPreviousRetirements") {
                        KazeEngineHost.awaitPreviousRetirements(flutterEngine, result)
                    } else {
                        result.notImplemented()
                    }
                }
            EventChannel(flutterEngine.dartExecutor.binaryMessenger, "$CHANNEL/shares")
                .setStreamHandler(shares.handler(applicationContext))
            registerContentThumbnails(flutterEngine.dartExecutor.binaryMessenger, "$CHANNEL/thumbnails", applicationContext.contentResolver)
            registerDocumentReader(flutterEngine.dartExecutor.binaryMessenger, "$CHANNEL/documents", applicationContext)
            if (Build.VERSION.SDK_INT >= 29) {
                registerMediaStore(flutterEngine.dartExecutor.binaryMessenger, "$CHANNEL/media", applicationContext.contentResolver, packageName)
            }
            KazeEngineHost.eventChannelInstalled = true
        }
        if (!isShareHost) {
            val priorShare = previous?.takeIf { it !== this && it.isShareHost }
            if (KazeEngineHost.promoting) {
                // The Activity has received the Intent's temporary grants.
                priorShare?.finishTransientShare()
                completePromotion()
            } else {
                if (priorShare?.shareSendRequested == true) KazeEngineHost.retainedShareHosts.add(priorShare)
                else priorShare?.finishTransientShare()
                if (KazeEngineHost.retainedShareHosts.isNotEmpty()) {
                    // A launcher/Overview entry raced the normal promotion.
                    // Forward grants before finishing any committed share.
                    runCatching { launchWorkspace(allowPending = true) }.onFailure { Log.w("Kaze", "Could not hand over share grants", it) }
                }
            }
        } else if (previous !== this && previous?.isShareHost == true) {
            // A replaced unsent tray can close immediately. A send in flight
            // retains its granting Activity until home has the permission.
            if (previous.shareSendRequested) KazeEngineHost.retainedShareHosts.add(previous)
            else previous.finishTransientShare()
        }
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "hasPendingShare" -> result.success(shares.hasPending)
                "beginShareSend" -> {
                    val allowed = isShareHost && !closingShare && !isFinishing
                    if (allowed) shareSendRequested = true
                    result.success(allowed)
                }
                "endShareSend" -> {
                    if (isShareHost) shareSendRequested = false
                    result.success(null)
                }
                "promoteFromShare" -> promoteShare(result)
                "backgroundTransfer" -> {
                    if (lifecycle.currentState.isAtLeast(Lifecycle.State.STARTED)) moveTaskToBack(true)
                    result.success(null)
                }
                "returnFromShare" -> {
                    if (isShareHost && !closingShare && pendingShareReturn == null) {
                        pendingShareReturn = result
                        window.decorView.postDelayed(shareReturnTimeout, SHARE_RETURN_TIMEOUT_MS)
                        if (shareSendRequested) {
                            // Dismissing the UI just after Send must not revoke
                            // the granted URI while the transfer is being created.
                            pendingShareReturn = null
                            window.decorView.removeCallbacks(shareReturnTimeout)
                            promoteShare(result)
                        } else {
                            finishTransientShare()
                        }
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
