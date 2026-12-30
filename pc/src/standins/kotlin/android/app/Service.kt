package android.app

import android.content.Context
import android.content.Intent
import android.os.IBinder

abstract class Service : Context() {
    abstract fun onBind(intent: Intent?): IBinder?
}
