package org.casavivachurg.casaviva_totem

import android.app.Activity
import android.content.Intent
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * Único lugar com os nomes do SiTef Sales App (antigo m-SiTef): action do
 * intent, extras de envio e de retorno, modalidade por forma de pagamento.
 *
 * CONFIRMAR NA HOMOLOGAÇÃO COM A CLOVER/SOFTWARE EXPRESS: todos os nomes e
 * valores abaixo (principalmente a modalidade do Pix e transacoesHabilitadas).
 */
object SitefContrato {
    const val ACTION = "br.com.softwareexpress.sitef.msitef.ACTIVITY_CLISITEF"
    const val REQUEST_CODE = 4710

    // Envio
    private const val EMPRESA = "empresaSitef"
    private const val ENDERECO = "enderecoSitef"
    private const val OPERADOR = "operador"
    private const val DATA = "data"
    private const val HORA = "hora"
    private const val NUMERO_CUPOM = "numeroCupom"
    private const val VALOR = "valor"
    private const val CNPJ_ESTABELECIMENTO = "CNPJ_CNPJ"
    private const val CNPJ_AUTOMACAO = "cnpj_automacao"
    private const val COM_EXTERNA = "comExterna"
    private const val MODALIDADE = "modalidade"
    private const val TRANSACOES_HABILITADAS = "transacoesHabilitadas"
    private const val NUM_PARCELAS = "numParcelas"
    private const val DUPLA_VALIDACAO = "isDoubleValidation"

    // Retorno
    private const val CODRESP = "CODRESP"
    private const val COMP_DADOS_CONF = "COMP_DADOS_CONF"
    private const val NSU_SITEF = "NSU_SITEF"
    private const val NSU_HOST = "NSU_HOST"
    private const val COD_AUTORIZACAO = "COD_AUTORIZACAO"
    private const val BANDEIRA = "BANDEIRA"
    private const val REDE_AUT = "REDE_AUT"
    private const val NUM_PARC = "NUM_PARC"
    private const val VIA_CLIENTE = "VIA_CLIENTE"

    /** Modalidade por forma: "2" débito, "3" crédito, "122" Pix (a confirmar). */
    private fun modalidade(forma: String): String = when (forma) {
        "debito" -> "2"
        "credito" -> "3"
        "pix" -> "122"
        else -> "0"
    }

    fun montarIntent(args: Map<String, Any?>): Intent {
        val agora = Date()
        val forma = args["forma"] as? String ?: ""
        val parcelas = (args["parcelas"] as? Number)?.toInt() ?: 1
        val intent = Intent(ACTION)
            .putExtra(EMPRESA, texto(args["empresaSitef"]))
            .putExtra(ENDERECO, texto(args["enderecoSitef"]))
            .putExtra(OPERADOR, texto(args["operador"]))
            .putExtra(DATA, SimpleDateFormat("yyyyMMdd", Locale.US).format(agora))
            .putExtra(HORA, SimpleDateFormat("HHmmss", Locale.US).format(agora))
            // A confirmar: formato/tamanho aceito para o número do cupom.
            .putExtra(NUMERO_CUPOM, texto(args["idTransacao"]))
            .putExtra(VALOR, ((args["valorCentavos"] as? Number)?.toLong() ?: 0L).toString())
            .putExtra(CNPJ_ESTABELECIMENTO, texto(args["cnpjEstabelecimento"]))
            .putExtra(CNPJ_AUTOMACAO, texto(args["cnpjAutomacao"]))
            .putExtra(COM_EXTERNA, "0")
            .putExtra(MODALIDADE, modalidade(forma))
            .putExtra(DUPLA_VALIDACAO, "0")
        // A confirmar: códigos de transacoesHabilitadas por forma (vazio =
        // o SiTef decide pelo que a modalidade permite).
        intent.putExtra(TRANSACOES_HABILITADAS, "")
        if (forma == "credito") intent.putExtra(NUM_PARCELAS, parcelas.toString())
        return intent
    }

    /**
     * Normaliza o retorno para a casca (chaves camelCase, mais todos os
     * extras em dadosBrutos). COMP_DADOS_CONF segue em dadosBrutos: é o dado
     * para uma confirmação/desfazimento manual, se a homologação exigir.
     */
    fun lerRetorno(resultCode: Int, data: Intent?): Map<String, Any?> {
        val extras = data?.extras
        val brutos = HashMap<String, String>()
        extras?.keySet()?.forEach { chave ->
            @Suppress("DEPRECATION")
            extras.get(chave)?.let { brutos[chave] = it.toString() }
        }
        return mapOf(
            "cancelado" to (resultCode == Activity.RESULT_CANCELED),
            "codResp" to brutos[CODRESP],
            "nsuSitef" to brutos[NSU_SITEF],
            "nsuHost" to brutos[NSU_HOST],
            "codigoAutorizacao" to brutos[COD_AUTORIZACAO],
            "bandeira" to brutos[BANDEIRA],
            "rede" to brutos[REDE_AUT],
            "parcelas" to brutos[NUM_PARC],
            "viaCliente" to brutos[VIA_CLIENTE],
            "temConfirmacao" to (brutos[COMP_DADOS_CONF] != null),
            "dadosBrutos" to brutos,
        )
    }

    private fun texto(valor: Any?): String = valor?.toString() ?: ""
}
