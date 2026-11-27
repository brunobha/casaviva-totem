import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers.dart';
import '../../configuracao/viewmodels/configuracao_atual.dart';
import '../ponte/ponte_totem.dart';

part 'totem_viewmodel.freezed.dart';
part 'totem_viewmodel.g.dart';

/// Fase da página web dentro da casca.
enum FaseTotem {
  /// Descobrindo o aparelho e destravando (antes da primeira carga).
  iniciando,
  carregando,
  pronto,

  /// Sem internet ou erro 5xx: tela nativa "Temporariamente indisponível".
  indisponivel,
}

/// Estado da tela do Totem.
@freezed
abstract class TotemState with _$TotemState {
  const factory TotemState({
    @Default(FaseTotem.iniciando) FaseTotem fase,
    @Default(false) bool simulado,
    @Default('') String versao,

    /// Contador: cada aumento pede à View para recarregar a página.
    @Default(0) int pedidoRecarga,
    String? motivo,
  }) = _TotemState;
}

/// ViewModel do Totem: prepara o aparelho (modo cliente, destravar), monta
/// o contexto da ponte e decide quando recarregar a página (nova tentativa
/// a cada [intervaloNovaTentativa] quando indisponível, e depois de
/// [limiteInatividade] sem toque, desde que não haja pagamento aberto).
@Riverpod(keepAlive: true)
class TotemViewModel extends _$TotemViewModel {
  static const intervaloNovaTentativa = Duration(seconds: 15);
  static const limiteInatividade = Duration(minutes: 30);

  Timer? _novaTentativa;
  Timer? _vigiaInatividade;
  DateTime _ultimoToque = DateTime.now();
  bool _erroNestaCarga = false;

  @override
  TotemState build() {
    ref.onDispose(() {
      _novaTentativa?.cancel();
      _vigiaInatividade?.cancel();
    });
    _vigiaInatividade = Timer.periodic(
      const Duration(minutes: 1),
      (_) => _conferirInatividade(),
    );
    Future.microtask(_iniciar);
    return const TotemState();
  }

  Future<void> _iniciar() async {
    final config = ref.read(configuracaoAtualProvider).value;
    if (config == null) return;
    final nativo = ref.read(totemNativoProvider);
    var clover = false;
    try {
      clover = (await nativo.estado()).clover;
      await nativo.iniciarKiosk(idFuncionario: config.idFuncionarioClover);
    } catch (_) {
      // Sem o lado nativo (ex.: teste) segue em modo simulado.
    }
    final versao = await ref.read(versaoAppProvider.future);
    if (!ref.mounted) return;
    final simulado = config.simular || !clover;
    ref.read(ponteTotemProvider).contexto = ContextoPonte(
      config: config,
      simulado: simulado,
      versao: versao,
    );
    state = state.copyWith(
      simulado: simulado,
      versao: versao,
      fase: FaseTotem.carregando,
      pedidoRecarga: state.pedidoRecarga + 1,
    );
  }

  /// Contexto mudou (reconfiguração): monta de novo e recarrega.
  void reiniciar() {
    state = state.copyWith(fase: FaseTotem.iniciando);
    _iniciar();
  }

  void paginaIniciou() => _erroNestaCarga = false;

  /// Erro na página principal (rede ou HTTP 5xx).
  void paginaFalhou(String motivo) {
    _erroNestaCarga = true;
    state = state.copyWith(fase: FaseTotem.indisponivel, motivo: motivo);
    _novaTentativa?.cancel();
    _novaTentativa = Timer(intervaloNovaTentativa, recarregar);
  }

  /// Fim da carga; devolve se a página está boa (para avisar
  /// `__totemPronto`).
  bool paginaCarregou() {
    if (_erroNestaCarga) return false;
    _novaTentativa?.cancel();
    state = state.copyWith(fase: FaseTotem.pronto, motivo: null);
    return true;
  }

  void registrarToque() => _ultimoToque = DateTime.now();

  void recarregar() {
    _ultimoToque = DateTime.now();
    state = state.copyWith(
      pedidoRecarga: state.pedidoRecarga + 1,
      fase: state.fase == FaseTotem.indisponivel
          ? FaseTotem.indisponivel
          : FaseTotem.carregando,
    );
  }

  void _conferirInatividade() {
    if (state.fase != FaseTotem.pronto) return;
    if (ref.read(ponteTotemProvider).pagamentoEmAndamento) return;
    if (DateTime.now().difference(_ultimoToque) >= limiteInatividade) {
      recarregar();
    }
  }
}
