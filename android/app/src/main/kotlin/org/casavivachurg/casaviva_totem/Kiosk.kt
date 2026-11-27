package org.casavivachurg.casaviva_totem

import android.app.Activity
import android.content.Context
import android.util.Log
import com.clover.sdk.Lockscreen
import com.clover.sdk.util.CloverAccount
import com.clover.sdk.util.CustomerMode
import com.clover.sdk.util.Platform2
import com.clover.sdk.v3.employees.EmployeeConnector

/**
 * Recursos de kiosk do Clover: identificar o aparelho, modo cliente e
 * destravar/travar a tela. Fora de um Clover Kiosk tudo vira no-op, para a
 * casca rodar em emulador/celular.
 */
class Kiosk(private val ctx: Context) {

    /** Aparelho Clover (qualquer modelo). */
    val ehClover: Boolean
        get() = try {
            Platform2.isClover()
        } catch (t: Throwable) {
            false
        }

    /** Clover Kiosk: Clover com o recurso CUSTOMER_ONLY. */
    val ehKiosk: Boolean
        get() = ehClover && try {
            Platform2.supportsFeature(ctx, Platform2.Feature.CUSTOMER_ONLY)
        } catch (t: Throwable) {
            false
        }

    fun modoClienteAtivo(): Boolean = ehKiosk && try {
        CustomerMode.getState(ctx) == CustomerMode.State.ENABLED
    } catch (t: Throwable) {
        false
    }

    /** Liga/desliga o modo cliente; devolve o estado final. */
    fun definirModoCliente(activity: Activity?, ativo: Boolean): Boolean {
        if (!ehKiosk) return false
        try {
            if (ativo) {
                if (activity != null) CustomerMode.enable(activity) else CustomerMode.enable(ctx)
            } else {
                if (activity != null) CustomerMode.disable(activity) else CustomerMode.disable(ctx)
            }
        } catch (t: Throwable) {
            Log.w(TAG, "Falha ao mudar o modo cliente", t)
        }
        return ativo
    }

    fun alternarModoCliente(activity: Activity?): Boolean =
        definirModoCliente(activity, !modoClienteAtivo())

    /**
     * Destrava a tela: funcionário padrão quando existe (unlockDefault), senão
     * o funcionário de reserva configurado. Bloqueante (EmployeeConnector):
     * chamar fora da thread principal. Precisa da permissão Employee Read.
     */
    fun destravar(idFuncionarioReserva: String?): String {
        if (!ehKiosk) return "Fora de um Clover Kiosk: nada a destravar."
        val tela = Lockscreen(ctx)
        return try {
            when {
                funcionarioPadraoExiste() ->
                    if (tela.unlockDefault()) "Destravado (funcionário padrão)."
                    else "unlockDefault() recusou."
                !idFuncionarioReserva.isNullOrBlank() ->
                    if (tela.unlock(idFuncionarioReserva)) "Destravado (funcionário $idFuncionarioReserva)."
                    else "unlock($idFuncionarioReserva) recusou."
                else ->
                    if (tela.unlockDefault()) "Destravado (funcionário padrão, sem conferência)."
                    else "Funcionário padrão não encontrado e nenhum funcionário de reserva configurado."
            }
        } catch (t: Throwable) {
            Log.w(TAG, "Falha ao destravar", t)
            "Falha ao destravar: ${t.message}"
        }
    }

    private fun funcionarioPadraoExiste(): Boolean {
        val conta = CloverAccount.getAccount(ctx) ?: return false
        val conector = EmployeeConnector(ctx, conta, null)
        return try {
            conector.connect()
            conector.getEmployee(Lockscreen.DEFAULT_EMPLOYEE_ID) != null
        } catch (t: Throwable) {
            Log.w(TAG, "Não foi possível ler o funcionário padrão", t)
            false
        } finally {
            conector.disconnect()
        }
    }

    companion object {
        private const val TAG = "CasaVivaKiosk"

        /** Erro fatal: sai do modo cliente e trava a tela (exigência Clover). */
        fun travarAposErro(ctx: Context) {
            val kiosk = Kiosk(ctx)
            if (!kiosk.ehKiosk) return
            try {
                CustomerMode.disable(ctx)
                Lockscreen(ctx).lock()
            } catch (t: Throwable) {
                Log.e(TAG, "Falha ao travar depois do erro", t)
            }
        }
    }
}
