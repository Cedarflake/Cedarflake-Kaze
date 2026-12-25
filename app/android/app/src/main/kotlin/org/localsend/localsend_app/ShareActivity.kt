package org.localsend.localsend_app

/** A separate transient host, never the launcher task. */
class ShareActivity : MainActivity() {
    override val isShareHost = true
}
