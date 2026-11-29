package org.casavivachurg.casaviva_totem

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import io.flutter.plugin.common.MethodChannel
import org.json.JSONArray
import org.json.JSONObject

/**
 * Abre o SiTef Sales App por startActivityForResult e devolve o retorno ao
 * Dart. Só um pagamento por vez (o Dart já garante; aqui é a segunda trava).
 *
 * Se o Android recriar a tela ou matar o processo enquanto o SiTef está na
 * frente, o retorno chega sem ninguém esperando: ele é guardado como "órfão"
 * (com os dados da transação em andamento) e entregue ao Dart depois
 * ([retirarOrfao]), para um aprovado nunca se perder.
 */
class PagamentoSitef(private val activity: () -> Activity?, private val ctx: () -> Context) {
    private var pendente: MethodChannel.Result? = null

    private val prefs get() = ctx().getSharedPreferences(PREFS, Context.MODE_PRIVATE)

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
            // Grava ANTES de abrir o SiTef: é o que permite reconhecer o retorno se o processo morrer no meio.
            val emAndamento = JSONObject()
                .put("idTransacao", args["idTransacao"])
                .put("valorCentavos", args["valorCentavos"])
                .put("forma", args["forma"])
                .put("parcelas", args["parcelas"] ?: 1)
            prefs.edit().putString(EM_ANDAMENTO, emAndamento.toString()).commit()
            atual.startActivityForResult(SitefContrato.montarIntent(args), SitefContrato.REQUEST_CODE)
            pendente = result
        } catch (e: ActivityNotFoundException) {
            prefs.edit().remove(EM_ANDAMENTO).commit()
            result.error("SITEF_AUSENTE", "O SiTef Sales App não está instalado.", null)
        }
    }

    /** Devolve true quando o resultado era do SiTef. */
    fun aoReceberResultado(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != SitefContrato.REQUEST_CODE) return false
        val retorno = SitefContrato.lerRetorno(resultCode, data)
        val result = pendente
        pendente = null

        if (result == null) {
            // Ninguém esperando (tela recriada/processo reiniciado): guarda para o Dart registrar depois.
            val emAndamento = prefs.getString(EM_ANDAMENTO, null)
            if (emAndamento != null) {
                val orfao = JSONObject().put("pedido", JSONObject(emAndamento)).put("retorno", paraJson(retorno))
                prefs.edit().putString(ORFAO, orfao.toString()).remove(EM_ANDAMENTO).commit()
            }
            return true
        }

        prefs.edit().remove(EM_ANDAMENTO).commit()
        result.success(retorno)
        return true
    }

    /** Activity destruída no meio: responde erro em vez de deixar o Dart esperando (o retorno, se vier, vira órfão). */
    fun cancelarPendente() {
        pendente?.error("INTERROMPIDO", "O pagamento foi interrompido.", null)
        pendente = null
    }

    /** Entrega (e apaga) o retorno órfão: {pedido: {...}, retorno: {...}} ou null. */
    fun retirarOrfao(): Map<String, Any?>? {
        val texto = prefs.getString(ORFAO, null) ?: return null
        prefs.edit().remove(ORFAO).commit()
        return try {
            @Suppress("UNCHECKED_CAST")
            deJson(JSONObject(texto)) as Map<String, Any?>
        } catch (e: Exception) {
            null
        }
    }

    private fun paraJson(valor: Any?): Any? = when (valor) {
        null -> JSONObject.NULL
        is Map<*, *> -> JSONObject().also { obj -> valor.forEach { (k, v) -> obj.put(k.toString(), paraJson(v)) } }
        is List<*> -> JSONArray().also { arr -> valor.forEach { arr.put(paraJson(it)) } }
        else -> valor
    }

    private fun deJson(valor: Any?): Any? = when (valor) {
        JSONObject.NULL -> null
        is JSONObject -> valor.keys().asSequence().associateWith { deJson(valor.get(it)) }
        is JSONArray -> (0 until valor.length()).map { deJson(valor.get(it)) }
        else -> valor
    }

    companion object {
        private const val PREFS = "casaviva_totem_pagamento"
        private const val EM_ANDAMENTO = "em_andamento"
        private const val ORFAO = "retorno_orfao"
    }
}
