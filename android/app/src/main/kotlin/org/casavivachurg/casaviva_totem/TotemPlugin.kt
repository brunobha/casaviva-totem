package org.casavivachurg.casaviva_totem

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.media.AudioManager
import android.media.ToneGenerator
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.PluginRegistry
import java.util.concurrent.Executors

/**
 * Plugin interno da casca (MethodChannel `casaviva/totem`): só despacha as
 * chamadas do Dart para [Kiosk], [Impressora] e [PagamentoSitef]. Chamadas
 * bloqueantes do SDK Clover rodam numa thread própria.
 */
class TotemPlugin :
    FlutterPlugin,
    MethodChannel.MethodCallHandler,
    ActivityAware,
    PluginRegistry.ActivityResultListener {

    private lateinit var canal: MethodChannel
    private lateinit var ctx: Context
    private lateinit var kiosk: Kiosk
    private lateinit var impressora: Impressora
    private var activity: Activity? = null
    private var binding: ActivityPluginBinding? = null
    private val pagamento = PagamentoSitef({ activity }, { ctx })
    private val fundo = Executors.newSingleThreadExecutor()
    private val principal = Handler(Looper.getMainLooper())

    override fun onAttachedToEngine(b: FlutterPlugin.FlutterPluginBinding) {
        ctx = b.applicationContext
        kiosk = Kiosk(ctx)
        impressora = Impressora(ctx)
        canal = MethodChannel(b.binaryMessenger, "casaviva/totem")
        canal.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(b: FlutterPlugin.FlutterPluginBinding) {
        canal.setMethodCallHandler(null)
        pagamento.cancelarPendente()
        fundo.shutdown()
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "estado" -> emFundo(result) {
                mapOf(
                    "clover" to kiosk.ehClover,
                    "kiosk" to kiosk.ehKiosk,
                    "modoCliente" to kiosk.modoClienteAtivo(),
                    "impressoraOk" to impressora.disponivel(),
                    "idAparelho" to idAparelho(),
                    "modelo" to Build.MODEL,
                    "versaoAndroid" to Build.VERSION.RELEASE,
                )
            }
            "iniciarKiosk" -> {
                val reserva = call.argument<String>("idFuncionario")
                emFundo(result) {
                    val texto = kiosk.destravar(reserva)
                    principal.post { kiosk.definirModoCliente(activity, true) }
                    texto
                }
            }
            "definirModoCliente" ->
                result.success(kiosk.definirModoCliente(activity, call.argument<Boolean>("ativo") == true))
            "alternarModoCliente" -> result.success(kiosk.alternarModoCliente(activity))
            "pagar" -> {
                @Suppress("UNCHECKED_CAST")
                pagamento.iniciar(call.arguments as? Map<String, Any?> ?: emptyMap(), result)
            }
            "retornoOrfao" -> result.success(pagamento.retirarOrfao())
            "imprimir" -> {
                @Suppress("UNCHECKED_CAST")
                val cupom = call.arguments as? Map<String, Any?> ?: emptyMap()
                emFundo(result) { impressora.imprimir(cupom); null }
            }
            "som" -> {
                tocar(call.argument<String>("tipo") ?: "aviso")
                result.success(null)
            }
            "travar" -> {
                Kiosk.travarAposErro(ctx)
                result.success(null)
            }
            "sair" -> {
                kiosk.definirModoCliente(activity, false)
                result.success(null)
                activity?.finishAndRemoveTask()
            }
            else -> result.notImplemented()
        }
    }

    private fun emFundo(result: MethodChannel.Result, tarefa: () -> Any?) {
        fundo.execute {
            try {
                val valor = tarefa()
                principal.post { result.success(valor) }
            } catch (t: Throwable) {
                principal.post { result.error("FALHA", t.message ?: t.toString(), null) }
            }
        }
    }

    private fun idAparelho(): String =
        Settings.Secure.getString(ctx.contentResolver, Settings.Secure.ANDROID_ID) ?: ""

    private fun tocar(tipo: String) {
        try {
            val tom = ToneGenerator(AudioManager.STREAM_NOTIFICATION, 80)
            val som = when (tipo) {
                "sucesso" -> ToneGenerator.TONE_PROP_ACK
                "erro" -> ToneGenerator.TONE_PROP_NACK
                else -> ToneGenerator.TONE_PROP_BEEP2
            }
            tom.startTone(som, 200)
            principal.postDelayed({ tom.release() }, 400)
        } catch (_: Throwable) {
            // Som é opcional.
        }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean =
        pagamento.aoReceberResultado(requestCode, resultCode, data)

    override fun onAttachedToActivity(b: ActivityPluginBinding) {
        activity = b.activity
        binding = b
        b.addActivityResultListener(this)
    }

    override fun onDetachedFromActivityForConfigChanges() = onDetachedFromActivity()

    override fun onReattachedToActivityForConfigChanges(b: ActivityPluginBinding) = onAttachedToActivity(b)

    override fun onDetachedFromActivity() {
        binding?.removeActivityResultListener(this)
        binding = null
        activity = null
    }
}
