import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers.dart';
import '../../../data/models/estado_aparelho.dart';
import '../../../data/models/resultado_pagamento.dart';
import '../../configuracao/viewmodels/configuracao_atual.dart';
import '../../totem/viewmodels/totem_viewmodel.dart';

part 'manutencao_viewmodel.freezed.dart';
part 'manutencao_viewmodel.g.dart';

/// Estado da tela de Manutenção.
@freezed
abstract class ManutencaoState with _$ManutencaoState {
  const factory ManutencaoState({
    @Default(false) bool ocupado,
    EstadoAparelho? aparelho,
    @Default(0) int pendentes,

    /// Resultado da última ação (mostrado no rodapé).
    String? mensagem,
  }) = _ManutencaoState;
}

/// ViewModel da Manutenção: ações do técnico sobre o aparelho. O teste de
/// pagamento usa o mesmo [servicoPagamentoProvider] da ponte, mas não entra
/// na lista de pendentes (não é venda).
@riverpod
class ManutencaoViewModel extends _$ManutencaoViewModel {
  @override
  ManutencaoState build() {
    Future.microtask(atualizar);
    return const ManutencaoState();
  }

  Future<void> atualizar() async {
    try {
      final aparelho = await ref.read(totemNativoProvider).estado();
      final pendentes = await ref
          .read(pagamentosPendentesRepositoryProvider)
          .listar();
      if (!ref.mounted) return;
      state = state.copyWith(aparelho: aparelho, pendentes: pendentes.length);
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(mensagem: 'Falha ao ler o aparelho: $e');
    }
  }

  Future<void> _executar(Future<String> Function() acao) async {
    if (state.ocupado) return;
    state = state.copyWith(ocupado: true, mensagem: null);
    String mensagem;
    try {
      mensagem = await acao();
    } catch (e) {
      mensagem = 'Falhou: $e';
    }
    if (!ref.mounted) return;
    state = state.copyWith(ocupado: false, mensagem: mensagem);
    await atualizar();
  }

  void recarregar() {
    ref.read(totemViewModelProvider.notifier).recarregar();
    state = state.copyWith(mensagem: 'Página recarregada.');
  }

  Future<void> alternarModoCliente() => _executar(() async {
    final ativo = await ref.read(totemNativoProvider).alternarModoCliente();
    return ativo ? 'Modo cliente ligado.' : 'Modo cliente desligado.';
  });

  Future<void> testarImpressao() => _executar(() async {
    final simulado = ref.read(totemViewModelProvider).simulado;
    final agora = DateTime.now();
    await ref.read(servicoImpressaoProvider).imprimir({
      'largura': 48,
      'itens': [
        {
          'tipo': 'texto',
          'texto': 'CASA VIVA',
          'alinhamento': 'centro',
          'tamanho': 'grande',
          'negrito': true,
        },
        {
          'tipo': 'texto',
          'texto': 'Teste de impressão',
          'alinhamento': 'centro',
        },
        {'tipo': 'linha'},
        {'tipo': 'colunas', 'esquerda': 'Data', 'direita': '$agora'},
        {
          'tipo': 'colunas',
          'esquerda': 'Total',
          'direita': 'R\$ 0,00',
          'negrito': true,
        },
        {'tipo': 'espaco', 'linhas': 1},
        {'tipo': 'qrcode', 'valor': 'casaviva-totem-teste'},
        {'tipo': 'corte'},
      ],
    }, simulado: simulado);
    return simulado ? 'Impressão simulada (veja o log).' : 'Cupom enviado.';
  });

  Future<void> testarPagamento(String forma) => _executar(() async {
    final config = ref.read(configuracaoAtualProvider).value!;
    final simulado = ref.read(totemViewModelProvider).simulado;
    final r = await ref
        .read(servicoPagamentoProvider)
        .pagar(
          PedidoPagamento(
            idTransacao: 'teste-${DateTime.now().millisecondsSinceEpoch}',
            valorCentavos: 1,
            forma: forma,
          ),
          config,
          simulado: simulado,
        );
    return '${r.status.name.toUpperCase()}: ${r.mensagem}'
        '${r.nsuSitef == null ? '' : ' (NSU ${r.nsuSitef})'}';
  });

  /// Depois de reconfigurar: refaz o contexto da ponte e recarrega.
  void aplicarNovaConfiguracao() =>
      ref.read(totemViewModelProvider.notifier).reiniciar();

  /// Volta ao totem religando o modo cliente (os 5 toques o desligaram).
  Future<void> voltarAoTotem() async {
    try {
      await ref.read(totemNativoProvider).definirModoCliente(true);
    } catch (_) {}
  }

  Future<void> sair() => ref.read(totemNativoProvider).sair();
}
