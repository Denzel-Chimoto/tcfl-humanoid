package com.livekit.example.VoiceAssistantFlutter

import android.app.Presentation
import android.content.Context
import android.hardware.display.DisplayManager
import android.os.Bundle
import android.view.Display
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.android.FlutterView
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.embedding.engine.loader.FlutterLoader


class MainActivity : FlutterActivity() {
    private val CHANNEL = "device_info_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val displayManager = getSystemService(Context.DISPLAY_SERVICE) as DisplayManager
        val displays = displayManager.displays

        // Find a secondary display (not the default one)
        val secondaryDisplay = displays.firstOrNull { it.displayId != Display.DEFAULT_DISPLAY }

        secondaryDisplay?.let {
            val presentation = CarouselPresentation(this, it)
            presentation.show()
        }
    }
}

class CarouselPresentation(
    private val activity: FlutterActivity,
    display: Display
) : Presentation(activity, display) {

    private lateinit var flutterEngine: FlutterEngine
    private lateinit var flutterView: FlutterView

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val loader = FlutterLoader()
        loader.startInitialization(activity.applicationContext)
        loader.ensureInitializationComplete(activity.applicationContext, null)

        val cached = FlutterEngineCache.getInstance().get("secondary_engine")
        if (cached != null) {
            flutterEngine = cached
        } else {
            flutterEngine = FlutterEngine(activity.applicationContext)

            flutterEngine.dartExecutor.executeDartEntrypoint(
                DartExecutor.DartEntrypoint(
                    loader.findAppBundlePath(),
                    "secondaryMain" // must exist in Dart with @pragma('vm:entry-point')
                )
            )

            FlutterEngineCache.getInstance().put("secondary_engine", flutterEngine)
        }

        flutterView = FlutterView(activity)
        flutterView.attachToFlutterEngine(flutterEngine)

        flutterEngine.lifecycleChannel.appIsResumed()

        setContentView(flutterView)
    }

    override fun onStop() {
        super.onStop()
        flutterView.detachFromFlutterEngine()
        // Do not destroy engine if you plan to reuse it
    }
}