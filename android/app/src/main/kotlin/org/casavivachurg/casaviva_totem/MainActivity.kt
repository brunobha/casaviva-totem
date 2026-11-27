package org.casavivachurg.casaviva_totem

import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

/**
 * Activity única da casca. Mantém a tela sempre acesa (exigência Clover) e
 * registra o plugin interno [TotemPlugin], que recebe também o resultado do
 * SiTef (o FlutterActivity repassa onActivityResult aos plugins).
 */
class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        flutterEngine.plugins.add(TotemPlugin())
    }
}
