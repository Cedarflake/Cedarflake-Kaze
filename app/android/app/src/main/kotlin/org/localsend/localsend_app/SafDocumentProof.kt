package org.localsend.localsend_app

import java.util.Locale

// DocumentsContract document IDs are opaque, not path components. This policy
// is independent of Android classes so a synthetic provider can exercise the
// exact decision that permits a destructive open.
internal const val SAF_DIRECTORY_MIME = "vnd.android.document/directory"

internal data class SafParentIdentity(val authority: String, val treeId: String, val documentId: String)
internal data class SafReturnedIdentity(val authority: String, val treeId: String?, val documentId: String)
internal data class SafChild(val id: String, val name: String, val mime: String, val size: Long?)

internal fun validateSafReceiveName(name: String) {
    require(
        name.isNotBlank() &&
            name == name.trimEnd('.', ' ') &&
            name.none { it == '/' || it == '\\' || it.code < 32 || it.code == 127 } &&
            !name.startsWith(".kaze-receive-", ignoreCase = true)
    ) { "Unsafe receive name" }
}

internal class SafChildSnapshot(children: List<SafChild>) {
    private val byId = children.associateBy { it.id }
    private val foldedNames = children.mapTo(hashSetOf()) { it.name.lowercase(Locale.ROOT) }
    val ids: Set<String> get() = byId.keys

    init {
        check(children.all { it.id.isNotEmpty() && it.name.isNotEmpty() && it.mime.isNotEmpty() } &&
            byId.size == children.size) { "Ambiguous document provider listing" }
    }

    fun get(id: String): SafChild? = byId[id]

    fun existingDirectory(name: String): SafChild? {
        val matches = byId.values.filter { it.name == name }
        if (matches.isEmpty()) return null
        check(matches.size == 1 && matches.single().mime == SAF_DIRECTORY_MIME) {
            "Ambiguous receive directory"
        }
        return matches.single()
    }

    fun hasName(name: String): Boolean = name.lowercase(Locale.ROOT) in foldedNames

    fun unusedFileName(name: String): String {
        if (!hasName(name)) return name
        val extensionIndex = name.lastIndexOf('.').takeIf { it > 0 } ?: name.length
        val stem = name.substring(0, extensionIndex)
        val extension = name.substring(extensionIndex)
        for (i in 2..10_000) {
            val candidate = "$stem ($i)$extension"
            if (!hasName(candidate)) return candidate
        }
        error("Too many conflicting document names")
    }
}

internal class SafDocumentProof(
    private val parent: SafParentIdentity,
    private val list: () -> SafChildSnapshot,
    private val create: (String, String) -> SafReturnedIdentity,
) {
    fun directory(name: String): SafChild {
        validateSafReceiveName(name)
        val before = list()
        val existing = before.existingDirectory(name)
        if (existing != null) {
            check(existing.id != parent.treeId && existing.id != parent.documentId) {
                "Document provider returned a directory cycle"
            }
            return existing
        }
        // A case-insensitive provider may otherwise reinterpret the name as
        // an existing sibling. Do not merge a directory with an ambiguous name.
        check(!before.hasName(name)) { "Ambiguous receive directory name" }
        return createFresh(before, name, SAF_DIRECTORY_MIME, directory = true)
    }

    fun <T> file(name: String, mime: String, open: (SafChild) -> T): T {
        validateSafReceiveName(name)
        check(mime != SAF_DIRECTORY_MIME) { "Invalid receive file type" }
        val before = list()
        val candidate = before.unusedFileName(name)
        val fresh = createFresh(before, candidate, mime, directory = false)
        // This is the only path that reaches the descriptor open. A provider
        // returning an existing URI, an unlisted ID or an ambiguous result
        // must never cause an existing document to be truncated.
        return open(fresh)
    }

    private fun createFresh(
        before: SafChildSnapshot,
        name: String,
        mime: String,
        directory: Boolean,
    ): SafChild {
        val returned = create(name, mime)
        check(
            returned.authority == parent.authority &&
                (returned.treeId == null || returned.treeId == parent.treeId) &&
                returned.documentId.isNotEmpty() &&
                returned.documentId != parent.documentId &&
                returned.documentId != parent.treeId &&
                returned.documentId !in before.ids
        ) { "Document provider did not prove a new receive document" }

        val after = list()
        val child = checkNotNull(after.get(returned.documentId)) { "Created document is not a direct child of the destination" }
        // A simultaneous provider-side change makes ownership ambiguous. It
        // is safer to leave the unproven URI untouched than to open or delete it.
        check(after.ids - before.ids == setOf(child.id) && after.ids.containsAll(before.ids)) {
            "Document provider listing changed during creation"
        }
        validateSafReceiveName(child.name)
        check(!before.hasName(child.name)) { "Document provider returned an occupied name" }
        if (directory) {
            check(child.mime == SAF_DIRECTORY_MIME && child.name == name) {
                "Document provider created a different directory"
            }
        } else {
            check(child.mime != SAF_DIRECTORY_MIME && child.size == 0L) {
                "Document provider did not prove a new empty file"
            }
        }
        return child
    }
}

internal fun verifySafRetry(parent: SafParentIdentity, expected: SafChild, current: SafChildSnapshot) {
    check(expected.id != parent.treeId && expected.id != parent.documentId &&
        current.get(expected.id)?.let { it.mime == expected.mime && it.name == expected.name } == true
    ) { "Previously created receive document could not be revalidated" }
}

/** The external-storage provider alone has path-shaped IDs. Never apply this
 * logic to arbitrary DocumentsProvider authorities; use the actual grant. */
internal fun grantedExternalStorageSuffix(volumeId: String, grantId: String, target: List<String>): List<String>? {
    val separator = grantId.indexOf(':')
    if (separator < 0) return null
    if (!grantId.substring(0, separator).equals(volumeId, ignoreCase = true)) return null
    val path = grantId.substring(separator + 1).trimEnd('/')
    val prefix = if (path.isEmpty()) emptyList() else path.split('/')
    // Do not accept path prefix aliases (e.g. Folder vs Folder2).
    if (prefix.size > target.size || prefix.indices.any { prefix[it] != target[it] }) return null
    return target.drop(prefix.size)
}
