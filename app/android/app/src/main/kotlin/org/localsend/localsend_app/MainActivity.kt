// Modified by Cedarflake for Kaze: receive original Android share URIs and filter document picks.
package org.localsend.localsend_app

import android.app.ActivityManager
import android.app.UiModeManager
import android.content.ClipData
import android.content.ContentResolver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.util.Log
import androidx.lifecycle.Lifecycle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.android.FlutterActivityLaunchConfigs.BackgroundMode
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.lang.ref.WeakReference

private const val REQUEST_CODE_LOCAL_NETWORK = 4
private const val SHARE_RETURN_TIMEOUT_MS = 1200L
private const val SHARE_PROMOTION_TIMEOUT_MS = 5000L
// Not available as a constant in compileSdk 36.
private const val PERMISSION_ACCESS_LOCAL_NETWORK = "android.permission.ACCESS_LOCAL_NETWORK"
private const val API_LEVEL_ANDROID_17 = 37

open class MainActivity : FlutterActivity() {
    private val documentPicker = AndroidDocumentPicker(this)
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
        if (recreateRequested || isFinishing || isDestroyed || isChangingConfigurations) return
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
            documentPicker.isPicking || pendingPermissionResult != null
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
        if (!isShareHost) KazeEngineHost.displacedWorkspace = WeakReference(this)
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
        else if (isShareHost) {
            val displaced = KazeEngineHost.displacedWorkspace
            KazeEngineHost.handler.post {
                KazeEngineHost.owner?.completePromotionRequestWhenReady()
                // Multi-resume can keep the launcher RESUMED across a share
                // on another display. It will not receive a second onResume.
                if (wasOwner && isFinishing && !isChangingConfigurations && !KazeEngineHost.promoting &&
                    KazeEngineHost.owner == null && displaced === KazeEngineHost.displacedWorkspace
                ) {
                    val workspace = displaced?.get()
                    if (workspace != null && workspace.detachedFromEngine &&
                        workspace.lifecycle.currentState.isAtLeast(Lifecycle.State.RESUMED)
                    ) workspace.reattachWorkspace()
                }
            }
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
        val descriptorReader = KazeEngineHost.installChannels(applicationContext, flutterEngine)
        if (!isShareHost) {
            KazeEngineHost.displacedWorkspace = null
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
        val safReceiver = KazeEngineHost.safReceiver(applicationContext)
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

                "pickDirectory", "pickDirectoryPath", "pickFiles", "pickVisualMedia" -> documentPicker.pick(call, result)

                "createDirectory" -> safReceiver.createDirectory(call, result)

                "resolveExternalStorageDirectory" -> safReceiver.resolveExternalStorageDirectory(call, result)

                "getFileDescriptor" -> descriptorReader.open(call, result)

                "cancelFileDescriptor" -> descriptorReader.cancel(call, result)

                "createFile" -> safReceiver.createFile(call, result)

                "openFileForWriting" -> safReceiver.reopen(call, result)

                "scanFile" -> handleScanFile(this, call, result)

                "openContentUri" -> {
                    openUri(context, call.argument<String>("uri")!!)
                    result.success(null)
                }

                "openGallery" -> {
                    openGallery(this)
                    result.success(null)
                }

                "isAnimationsEnabled" -> {
                    result.success(isAnimationsEnabled(this))
                }

                "getDownloadsDirectory" -> {
                    result.success(getDownloadsDirectory())
                }
                "openDownloads" -> openDownloads(this, result)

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

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        documentPicker.onActivityResult(requestCode, resultCode, data)
    }
}
