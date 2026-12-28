package app.absentmotion.recorder

import android.content.Context
import kotlinx.coroutines.flow.MutableStateFlow





object DesktopScreenRecorder {
    val recording = MutableStateFlow(false)
    val message = MutableStateFlow<String?>(null)

    fun start(context: Context): Boolean = false
    fun stop() {}
}
