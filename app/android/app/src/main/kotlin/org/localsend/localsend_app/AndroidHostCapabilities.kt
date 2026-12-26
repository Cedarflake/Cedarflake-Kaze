package org.localsend.localsend_app

import android.content.Context
import android.provider.Settings

internal fun isAnimationsEnabled(context: Context): Boolean {
    return Settings.Global.getFloat(context.contentResolver,
        Settings.Global.ANIMATOR_DURATION_SCALE, 1.0f) != 0.0f
}
