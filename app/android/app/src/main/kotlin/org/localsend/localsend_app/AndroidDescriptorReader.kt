package org.localsend.localsend_app

import android.content.ContentResolver
import android.content.Context
import android.net.Uri
import android.os.CancellationSignal
import android.os.Handler
import android.os.Looper
import android.os.ParcelFileDescriptor
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.ArrayBlockingQueue
import java.util.concurrent.RejectedExecutionException
import java.util.concurrent.ThreadPoolExecutor
import java.util.concurrent.TimeUnit

/** Engine-scoped requests. Only the main thread can cancel or transfer ownership. */
internal class AndroidDescriptorReader(private val app: Context) {
    private companion object {
        // A provider can ignore cancellation or block the cancellation Binder call.
        // Bound both pools across engine restarts and leave room for a second upload.
        const val MAX_PENDING = 20
        const val OPEN_TIMEOUT_MS = 90_000L
        fun pool(size: Int, name: String) = ThreadPoolExecutor(
            size, size, 30L, TimeUnit.SECONDS, ArrayBlockingQueue<Runnable>(16),
            { runnable -> Thread(runnable, name).also { it.isDaemon = true } }
        ).apply { allowCoreThreadTimeOut(true) }
        val reads = pool(4, "Kaze-document-read")
        val cancellations = pool(2, "Kaze-document-cancel")
    }

    private val main = Handler(Looper.getMainLooper())
    private val pending = mutableMapOf<Any, Request>()
    private var retired = false

    private inner class Request(
        val id: Any,
        val result: MethodChannel.Result,
        val uri: Uri,
        val expectedSize: Long?,
        val expectedModified: String?,
    ) : Runnable {
        val signal = CancellationSignal()
        val timeout = Runnable { abort(this, "OPEN_TIMEOUT") }
        @Volatile var cancelled = false

        override fun run() {
            if (cancelled) return
            var owned: ParcelFileDescriptor? = null
            try {
                val fd = checkNotNull(app.contentResolver.openFileDescriptor(uri, "r", signal)) {
                    "The content provider did not return a file descriptor"
                }
                owned = fd
                if (cancelled) return
                if (expectedSize != null) {
                    verifyClipboardSource(app, uri, fd, expectedSize, expectedModified, signal)
                }
                if (!cancelled && main.post { deliver(this, fd) }) owned = null
            } catch (e: Exception) {
                if (!cancelled) main.post {
                    if (take(this)) {
                        val code = if (e is SecurityException) "PERMISSION_DENIED" else "OPEN_FAILED"
                        result.error(code, e.message, null)
                    }
                }
            } finally {
                owned?.let { runCatching { it.close() } }
            }
        }
    }

    fun open(call: MethodCall, result: MethodChannel.Result) {
        // The legacy documents channel invokes us on its background queue.
        if (Looper.myLooper() != main.looper) {
            main.post { open(call, result) }
            return
        }
        val uri = call.argument<String>("uri")?.let(Uri::parse)
        val id = call.argument<String>("requestId") ?: Any()
        if (uri == null || uri.scheme != ContentResolver.SCHEME_CONTENT || uri.authority.isNullOrEmpty()) {
            result.error("INVALID_ARGUMENT", "Expected a content:// URI", null)
            return
        }
        if (retired || id in pending || pending.size >= MAX_PENDING) {
            result.error(if (retired) "ENGINE_RETIRED" else "BUSY", "Document reader unavailable", null)
            return
        }
        val request = Request(id, result, uri, call.argument<Number>("expectedSize")?.toLong(), call.argument("expectedModified"))
        pending[id] = request
        try {
            reads.execute(request)
            main.postDelayed(request.timeout, OPEN_TIMEOUT_MS)
        } catch (_: RejectedExecutionException) {
            pending.remove(id)
            result.error("BUSY", "Document reader busy", null)
        }
    }

    fun cancel(call: MethodCall, result: MethodChannel.Result) {
        val id = call.argument<String>("requestId")
        if (id != null) pending[id]?.let { abort(it, "CANCELLED") }
        result.success(null)
    }

    fun retire() {
        retired = true
        pending.values.toList().forEach { abort(it, "ENGINE_RETIRED") }
    }

    private fun take(request: Request): Boolean {
        if (pending[request.id] !== request) return false
        pending.remove(request.id)
        main.removeCallbacks(request.timeout)
        return true
    }

    private fun abort(request: Request, code: String) {
        if (!take(request)) return
        request.cancelled = true
        if (!reads.remove(request)) {
            val signal = request.signal
            runCatching { cancellations.execute { runCatching { signal.cancel() } } }
        }
        runCatching { request.result.error(code, "Document open stopped", null) }
    }

    private fun deliver(request: Request, descriptor: ParcelFileDescriptor) {
        if (!take(request)) {
            runCatching { descriptor.close() }
            return
        }
        var detached: Int? = null
        try {
            descriptor.use {
                val fd = it.detachFd()
                detached = fd
                request.result.success(fd)
                detached = null
            }
        } catch (e: Exception) {
            detached?.let { fd -> runCatching { ParcelFileDescriptor.adoptFd(fd).close() } }
            runCatching { request.result.error("OPEN_FAILED", e.message, null) }
        }
    }
}
