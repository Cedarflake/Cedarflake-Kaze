package org.localsend.localsend_app

import android.content.Context
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.util.Log
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import java.lang.ref.WeakReference

internal const val CHANNEL = "org.localsend.localsend_app/localsend"
private const val ENGINE_LIFECYCLE_CHANNEL = "org.localsend.localsend_app/engine_lifecycle"
// Dart has four seconds to retire its network workers, including file cleanup.
// Leave time for the platform response before abandoning an unresponsive engine.
private const val ENGINE_RELEASE_TIMEOUT_MS = 5000L

// Both hosts display a single Dart session. A host change must not restart
// discovery, the selection provider, or an already running transfer.
internal data class SharePromotion(val source: MainActivity, val result: MethodChannel.Result)

internal object KazeEngineHost {
    var pendingPromotion: SharePromotion? = null
    val handler = Handler(Looper.getMainLooper())
    var engine: FlutterEngine? = null
    var shares = AndroidShares()
    var owner: MainActivity? = null
    var displacedWorkspace: WeakReference<MainActivity>? = null
    private var eventChannelInstalled = false
    var promoting = false
    val retainedShareHosts = linkedSetOf<MainActivity>()
    private val retiringEngines = linkedSetOf<FlutterEngine>()
    private val retirementWaiters = mutableListOf<Pair<FlutterEngine, MethodChannel.Result>>()
    private var clipboard: KazeClipboard? = null
    private var safWorker: AndroidSafReceiver? = null
    private var descriptorReader: AndroidDescriptorReader? = null

    fun safReceiver(context: Context): AndroidSafReceiver =
        safWorker ?: AndroidSafReceiver(context.applicationContext).also { safWorker = it }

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

    // Install application-context handlers once for this engine. Only the
    // activity method channel is rebound when the visible host changes.
    fun installChannels(context: Context, flutterEngine: FlutterEngine): AndroidDescriptorReader {
        if (!eventChannelInstalled) {
            MethodChannel(flutterEngine.dartExecutor.binaryMessenger, ENGINE_LIFECYCLE_CHANNEL)
                .setMethodCallHandler { call, result ->
                    if (call.method == "awaitPreviousRetirements") {
                        awaitPreviousRetirements(flutterEngine, result)
                    } else {
                        result.notImplemented()
                    }
                }
            EventChannel(flutterEngine.dartExecutor.binaryMessenger, "$CHANNEL/shares")
                .setStreamHandler(shares.handler(context))
            registerContentThumbnails(flutterEngine.dartExecutor.binaryMessenger, "$CHANNEL/thumbnails", context.contentResolver)
            clipboard = KazeClipboard(context.applicationContext, flutterEngine.dartExecutor.binaryMessenger)
            val reader = AndroidDescriptorReader(context.applicationContext)
            descriptorReader = reader
            registerDocumentReader(flutterEngine.dartExecutor.binaryMessenger, "$CHANNEL/documents", context, reader)
            if (Build.VERSION.SDK_INT >= 29) {
                registerMediaStore(flutterEngine.dartExecutor.binaryMessenger, "$CHANNEL/media", context.contentResolver, context.packageName)
            }
            eventChannelInstalled = true
        }
        return checkNotNull(descriptorReader)
    }

    fun release() {
        pendingPromotion?.result?.error("SHARE_PROMOTION_FAILED", "Workspace closed during share handoff", null)
        pendingPromotion = null
        // Retire this specific engine before asking Dart to stop. A new Activity
        // may open while shutdown is in flight; it must obtain a fresh engine,
        // and the old callback must never touch the new host's state.
        val retiringEngine = engine
        engine = null
        safWorker?.retire()
        safWorker = null
        descriptorReader?.retire()
        descriptorReader = null
        clipboard?.close()
        clipboard = null
        shares.close()
        shares = AndroidShares()
        owner = null
        displacedWorkspace = null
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
