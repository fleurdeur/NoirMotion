package android.media.projection

import android.content.Intent

open class MediaProjectionManager {
    open fun createScreenCaptureIntent(): Intent = Intent()
}
