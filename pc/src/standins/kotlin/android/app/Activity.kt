package android.app

import android.content.Context
import android.view.Window

open class Activity : Context() {
    val window: Window get() = Window()

    companion object {
        const val RESULT_OK = -1
        const val RESULT_CANCELED = 0
    }
}
