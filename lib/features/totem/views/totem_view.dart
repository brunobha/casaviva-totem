import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/totem_config.dart';
import '../../configuracao/viewmodels/configuracao_atual.dart';
import '../../manutencao/views/manutencao_view.dart';
import '../../manutencao/widgets/pin_dialog.dart';
import '../ponte/ponte_totem.dart';
import '../viewmodels/totem_viewmodel.dart';
import '../widgets/canto_secreto.dart';
import '../widgets/indisponivel.dart';

/// Tela única do dia a dia: a interface web do servidor em tela cheia, com
/// a ponte `TotemNativo`, a tela nativa de indisponível por cima quando a
/// página não carrega e o canto secreto da Manutenção. O
/// [WebViewController] mora aqui (objeto de plataforma); as decisões de
/// quando recarregar ficam no [TotemViewModel].
class TotemView extends ConsumerStatefulWidget {
  const TotemView({super.key});

  @override
  ConsumerState<TotemView> createState() => _TotemViewState();
}

class _TotemViewState extends ConsumerState<TotemView> {
  static const _intervaloVigia = Duration(seconds: 60);

  late final WebViewController _controller;
  Timer? _vigia;
  String? _urlPrincipal;

  TotemConfig get _config => ref.read(configuracaoAtualProvider).value!;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(AppColors.ink)
      ..enableZoom(false)
      ..addJavaScriptChannel('TotemNativo', onMessageReceived: _mensagem)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: _navegacao,
          onPageStarted: (url) {
            _urlPrincipal = url;
            ref.read(totemViewModelProvider.notifier).paginaIniciou();
          },
          onPageFinished: (_) => _paginaCarregou(),
          onWebResourceError: (erro) {
            if (erro.isForMainFrame ?? true) {
              ref
                  .read(totemViewModelProvider.notifier)
                  .paginaFalhou(erro.description);
            }
          },
          onHttpError: (erro) {
            final status = erro.response?.statusCode ?? 0;
            final principal = erro.request?.uri.toString() == _urlPrincipal;
            if (status >= 500 && principal) {
              ref
                  .read(totemViewModelProvider.notifier)
                  .paginaFalhou('HTTP $status');
            }
          },
        ),
      );
    final plataforma = _controller.platform;
    if (plataforma is AndroidWebViewController) {
      plataforma.setMediaPlaybackRequiresUserGesture(false);
    }
    _vigia = Timer.periodic(_intervaloVigia, (_) => _conferirResposta());
  }

  @override
  void dispose() {
    _vigia?.cancel();
    super.dispose();
  }

  NavigationDecision _navegacao(NavigationRequest pedido) {
    if (!pedido.isMainFrame) return NavigationDecision.navigate;
    final uri = Uri.tryParse(pedido.url);
    if (uri == null) return NavigationDecision.prevent;
    if (uri.scheme == 'about' || uri.scheme == 'data') {
      return NavigationDecision.navigate;
    }
    final web = uri.scheme == 'https' || uri.scheme == 'http';
    return web && uri.host == _config.host
        ? NavigationDecision.navigate
        : NavigationDecision.prevent;
  }

  Future<void> _paginaCarregou() async {
    final boa = ref.read(totemViewModelProvider.notifier).paginaCarregou();
    if (!boa) return;
    final estado = ref.read(totemViewModelProvider);
    await _controller.runJavaScript(
      PonteTotem.scriptPronto(versao: estado.versao, simulado: estado.simulado),
    );
  }

  Future<void> _mensagem(JavaScriptMessage mensagem) async {
    ref.read(totemViewModelProvider.notifier).registrarToque();
    final resposta = await ref
        .read(ponteTotemProvider)
        .processar(mensagem.message);
    if (!mounted) return;
    try {
      await _controller.runJavaScript(resposta.javascript);
    } catch (_) {
      // Página trocou no meio: o pagamento aprovado segue nos pendentes.
    }
  }

  /// Página travada (JavaScript não responde): recarrega.
  Future<void> _conferirResposta() async {
    final estado = ref.read(totemViewModelProvider);
    if (estado.fase != FaseTotem.pronto) return;
    if (ref.read(ponteTotemProvider).pagamentoEmAndamento) return;
    try {
      await _controller
          .runJavaScriptReturningResult('1')
          .timeout(const Duration(seconds: 10));
    } catch (_) {
      ref.read(totemViewModelProvider.notifier).recarregar();
    }
  }

  Future<void> _abrirManutencao() async {
    // Exigência Clover: os 5 toques alternam o modo cliente.
    try {
      await ref.read(totemNativoProvider).alternarModoCliente();
    } catch (_) {}
    if (!mounted) return;
    final liberado = await pedirPin(context, _config.pin);
    if (!liberado || !mounted) return;
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const ManutencaoView()));
  }

  @override
  Widget build(BuildContext context) {
    final estado = ref.watch(totemViewModelProvider);
    ref.listen(totemViewModelProvider.select((e) => e.pedidoRecarga), (_, _) {
      _controller.loadRequest(Uri.parse(_config.url));
    });

    return Scaffold(
      backgroundColor: AppColors.ink,
      body: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (_) =>
            ref.read(totemViewModelProvider.notifier).registrarToque(),
        child: Stack(
          children: [
            Positioned.fill(
              child: Opacity(
                // Fundo ink até a primeira carga terminar.
                opacity: estado.fase == FaseTotem.pronto ? 1 : 0,
                child: WebViewWidget(controller: _controller),
              ),
            ),
            if (estado.fase == FaseTotem.indisponivel)
              Positioned.fill(
                child: Indisponivel(
                  marca: _config.marca,
                  onTentarAgora: ref
                      .read(totemViewModelProvider.notifier)
                      .recarregar,
                ),
              ),
            Positioned(
              top: 0,
              right: 0,
              child: CantoSecreto(onAtivado: _abrirManutencao),
            ),
          ],
        ),
      ),
    );
  }
}
