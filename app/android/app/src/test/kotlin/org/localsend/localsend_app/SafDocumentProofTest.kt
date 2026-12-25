package org.localsend.localsend_app

/**
 * Runs on a plain JVM without Android or additional test dependencies.
 * Exercise the same proof callbacks used by AndroidSafReceiver before it
 * requests a writable descriptor.
 */
object SafDocumentProofTest {
    private val parent = SafParentIdentity("provider.test", "root:selected", "opaque-parent/42")
    private val old = SafChild("existing/7", "notes.txt", "text/plain", 8)

    private class FakeProvider {
        val rows = mutableListOf(old)
        val contents = mutableMapOf(old.id to "previous")
        val requests = mutableListOf<String>()
        val opened = mutableListOf<String>()
        var createOverride: ((String, String) -> SafReturnedIdentity)? = null
        val proof = SafDocumentProof(
            parent,
            list = { SafChildSnapshot(rows.toList()) },
            create = { name, type ->
                requests.add(name)
                createOverride?.invoke(name, type) ?: run {
                    val child = SafChild("opaque-new/9", name, type, if (type == SAF_DIRECTORY_MIME) null else 0)
                    rows.add(child)
                    contents[child.id] = ""
                    SafReturnedIdentity(parent.authority, parent.treeId, child.id)
                }
            }
        )

        fun receive(name: String = old.name) = proof.file(name, "text/plain") {
            opened.add(it.id)
            // Simulated descriptor open with mode wt.
            contents[it.id] = "incoming"
            it
        }

        fun reject(receiveName: String = old.name) {
            check(runCatching { receive(receiveName) }.isFailure)
            check(opened.isEmpty()) { "An unsafe provider reached the write callback" }
            check(contents[old.id] == "previous") { "Existing file was truncated" }
        }
    }

    @JvmStatic
    fun main(args: Array<String>) {
        FakeProvider().apply {
            val received = receive()
            check(received.id == "opaque-new/9")
            check(received.name == "notes (2).txt")
            check(requests == listOf("notes (2).txt"))
            check(contents[old.id] == "previous")
            check(contents[received.id] == "incoming")
        }
        // The original bug: createDocument returns a preexisting URI.
        FakeProvider().apply {
            createOverride = { _, _ -> SafReturnedIdentity(parent.authority, parent.treeId, old.id) }
            reject()
        }
        FakeProvider().apply {
            createOverride = { _, _ -> SafReturnedIdentity("other.provider", parent.treeId, old.id) }
            reject()
        }
        FakeProvider().apply {
            createOverride = { name, type ->
                rows.add(SafChild("new", name, type, 0))
                SafReturnedIdentity(parent.authority, "other-tree", "new")
            }
            reject()
        }
        FakeProvider().apply {
            createOverride = { _, _ -> SafReturnedIdentity(parent.authority, parent.treeId, parent.documentId) }
            reject()
        }
        FakeProvider().apply {
            createOverride = { _, _ -> SafReturnedIdentity(parent.authority, parent.treeId, "not-a-child") }
            reject()
        }
        FakeProvider().apply {
            createOverride = { name, type ->
                rows.add(SafChild("new", name, type, null))
                SafReturnedIdentity(parent.authority, parent.treeId, "new")
            }
            reject()
        }
        FakeProvider().apply {
            createOverride = { name, type ->
                rows.add(SafChild("new", name, type, 4))
                SafReturnedIdentity(parent.authority, parent.treeId, "new")
            }
            reject()
        }
        FakeProvider().apply {
            createOverride = { name, type ->
                rows.add(SafChild("new", name, type, 0))
                rows.add(SafChild("new2", "another", type, 0))
                SafReturnedIdentity(parent.authority, parent.treeId, "new")
            }
            reject()
        }
        FakeProvider().apply {
            createOverride = { name, type ->
                rows.add(SafChild("new", name, type, 0))
                rows.add(SafChild("new", "ambiguous", type, 0))
                SafReturnedIdentity(parent.authority, parent.treeId, "new")
            }
            reject()
        }
        FakeProvider().apply {
            createOverride = { _, type ->
                rows.add(SafChild("new", old.name, type, 0))
                SafReturnedIdentity(parent.authority, parent.treeId, "new")
            }
            reject()
        }
        FakeProvider().apply {
            createOverride = { name, _ ->
                rows.add(SafChild("new", name, SAF_DIRECTORY_MIME, null))
                SafReturnedIdentity(parent.authority, parent.treeId, "new")
            }
            reject()
        }
        // A single non-tree document URI is not itself authority to write:
        // the same opaque ID must be found as the fresh direct child and the
        // Android worker reconstructs the canonical URI under the grant.
        FakeProvider().apply {
            createOverride = { name, type ->
                rows.add(SafChild("other opaque ID", name, type, 0))
                SafReturnedIdentity(parent.authority, null, "other opaque ID")
            }
            check(receive().id == "other opaque ID")
        }
        FakeProvider().apply {
            rows.add(SafChild("opaque-subdir/no-relation", "photos", SAF_DIRECTORY_MIME, null))
            check(proof.directory("photos").id == "opaque-subdir/no-relation")
            check(requests.isEmpty())
            check(runCatching { proof.directory(old.name) }.isFailure)
            check(requests.isEmpty())
        }
        FakeProvider().apply {
            check(proof.directory("new folder").id == "opaque-new/9")
        }
        FakeProvider().apply {
            rows.add(SafChild("dir1", "photos", SAF_DIRECTORY_MIME, null))
            rows.add(SafChild("dir2", "photos", SAF_DIRECTORY_MIME, null))
            check(runCatching { proof.directory("photos") }.isFailure)
            check(requests.isEmpty())
        }
        FakeProvider().apply {
            val received = receive()
            // Size can change on an owned retry, but identity cannot.
            val current = received.copy(size = 8)
            verifySafRetry(parent, received, SafChildSnapshot(listOf(current)))
            check(runCatching { verifySafRetry(parent, received, SafChildSnapshot(listOf(current.copy(name = "moved.txt")))) }.isFailure)
            check(runCatching { verifySafRetry(parent, received, SafChildSnapshot(emptyList())) }.isFailure)
        }
        for (name in listOf("..", ".", "../outside", "a/b", "a\\b", "file\u0000.txt", ".KaZe-ReCeIvE-forged", "name. ", " ")) {
            FakeProvider().apply { reject(name); check(requests.isEmpty()) }
        }

        check(grantedExternalStorageSuffix("ABCD-EF12", "abcd-ef12:Documents", listOf("Documents", "Folder")) == listOf("Folder"))
        check(grantedExternalStorageSuffix("ABCD-EF12", "ABCD-EF12:", listOf("Documents")) == listOf("Documents"))
        check(grantedExternalStorageSuffix("ABCD-EF12", "ABCD-EF12:Doc", listOf("Documents", "Folder")) == null)
        check(grantedExternalStorageSuffix("ABCD-EF12", "1234-5678:Documents", listOf("Documents")) == null)

        println("SAF document proof: all synthetic provider cases passed")
    }
}
