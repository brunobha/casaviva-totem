package org.casavivachurg.casaviva_totem

import android.content.Context
import android.util.Log
import com.clover.sdk.util.CloverAccount
import com.clover.sdk.util.Platform2
import com.clover.sdk.v1.printer.Category
import com.clover.sdk.v1.printer.PrinterConnector
import com.clover.sdk.v1.printer.job.ImagePrintJob

/**
 * Impressora embutida do Clover: o cupom vira imagem ([CupomRenderer]) e
 * vai num ImagePrintJob. Fora de um Clover só registra no log. Métodos
 * bloqueantes: chamar fora da thread principal.
 */
class Impressora(private val ctx: Context) {

    private val ehClover: Boolean
        get() = try {
            Platform2.isClover()
        } catch (t: Throwable) {
            false
        }

    /** Há impressora de recibo configurada no Clover. */
    fun disponivel(): Boolean {
        if (!ehClover) return false
        val conta = CloverAccount.getAccount(ctx) ?: return false
        val conector = PrinterConnector(ctx, conta, null)
        return try {
            conector.getPrinters(Category.RECEIPT)?.isNotEmpty() == true
        } catch (t: Throwable) {
            Log.w(TAG, "Não foi possível consultar a impressora", t)
            false
        } finally {
            conector.disconnect()
        }
    }

    fun imprimir(cupom: Map<String, Any?>) {
        val imagem = CupomRenderer.desenhar(cupom)
        if (!ehClover) {
            Log.i(TAG, "Impressão fora do Clover: ${imagem.width}x${imagem.height}px (só log)")
            return
        }
        val conta = CloverAccount.getAccount(ctx)
            ?: throw IllegalStateException("Conta Clover não encontrada no aparelho.")
        ImagePrintJob.Builder().bitmap(imagem).build().print(ctx, conta)
    }

    private companion object {
        const val TAG = "CasaVivaImpressora"
    }
}
