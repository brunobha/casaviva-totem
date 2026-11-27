package org.casavivachurg.casaviva_totem

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

/**
 * Abre a casca sozinha quando o aparelho liga (o Clover reinicia todo dia).
 * Exigência Clover: BOOT_COMPLETED iniciando a MainActivity em nova tarefa.
 */
class BootReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != Intent.ACTION_BOOT_COMPLETED) return
        val abrir = Intent(context, MainActivity::class.java)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        context.startActivity(abrir)
    }
}
