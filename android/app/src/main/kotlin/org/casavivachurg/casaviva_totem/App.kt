package org.casavivachurg.casaviva_totem

import android.app.Application

/**
 * Application própria só para a exigência Clover de erro inesperado: antes
 * do processo morrer, sai do modo cliente e trava a tela, depois repassa ao
 * handler padrão.
 */
class App : Application() {
    override fun onCreate() {
        super.onCreate()
        val padrao = Thread.getDefaultUncaughtExceptionHandler()
        Thread.setDefaultUncaughtExceptionHandler { thread, erro ->
            Kiosk.travarAposErro(this)
            padrao?.uncaughtException(thread, erro)
        }
    }
}
