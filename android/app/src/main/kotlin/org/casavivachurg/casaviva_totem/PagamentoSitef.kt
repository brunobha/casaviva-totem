package org.casavivachurg.casaviva_totem

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import io.flutter.plugin.common.MethodChannel

/**
 * Abre o SiTef Sales App por startActivityForResult e devolve o retorno ao
 * Dart. Só um pagamento por vez (o Dart já garante; aqui é a segunda trava).
 */
class PagamentoSitef(private val activity: () -> Activity?) {
    private var pendente: MethodChannel.Result? = null

    fun iniciar(args: Map<String, Any?>, result: MethodChannel.Result) {
        if (pendente != null) {
            result.error("OCUPADO", "Já existe um pagamento em andamento.", null)
            return
        }
        val atual = activity()
        if (atual == null) {
            result.error("SEM_TELA", "A tela do totem não está ativa.", null)
            return
        }
        try {
            atual.startActivityForResult(SitefContrato.montarIntent(args), SitefContrato.REQUEST_CODE)
            pendente = result
        } catch (e: ActivityNotFoundException) {
            result.error("SITEF_AUSENTE", "O SiTef Sales App não está instalado.", null)
        }
    }

    /** Devolve true quando o resultado era do SiTef. */
    fun aoReceberResultado(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != SitefContrato.REQUEST_CODE) return false
        val result = pendente ?: return true
        pendente = null
        result.success(SitefContrato.lerRetorno(resultCode, data))
        return true
    }

    /** Activity destruída no meio: responde erro em vez de deixar o Dart esperando. */
    fun cancelarPendente() {
        pendente?.error("INTERROMPIDO", "O pagamento foi interrompido.", null)
        pendente = null
    }
}
