package org.localsend.localsend_app

import java.util.Locale
import java.util.TimeZone

/** Plain JVM check: shared and picked file metadata must not depend on an Activity or device locale. */
object AndroidFileMetadataTest {
    @JvmStatic
    fun main(args: Array<String>) {
        val locale = Locale.getDefault()
        val timeZone = TimeZone.getDefault()
        try {
            Locale.setDefault(Locale.JAPAN)
            TimeZone.setDefault(TimeZone.getTimeZone("GMT+11:00"))
            val timestamp = 1234L.toRfc3339()
            check(timestamp == "1970-01-01T00:00:01.234Z")
            check(FileInfo("fixture.txt", 4294967296L, "content://fixture/1", timestamp).toMap() == mapOf(
                "name" to "fixture.txt",
                "size" to 4294967296L,
                "uri" to "content://fixture/1",
                "lastModified" to timestamp
            ))
            check(FileInfo("unknown.bin", 0, "content://fixture/2", null).toMap().containsKey("lastModified"))
            check(FileInfo("unknown.bin", 0, "content://fixture/2", null).toMap()["lastModified"] == null)
        } finally {
            Locale.setDefault(locale)
            TimeZone.setDefault(timeZone)
        }
        println("AndroidFileMetadataTest passed")
    }
}
