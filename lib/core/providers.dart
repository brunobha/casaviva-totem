import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../data/repositories/configuracao_repository.dart';
import '../data/repositories/pagamentos_pendentes_repository.dart';
import '../data/services/servico_impressao.dart';
import '../data/services/servico_pagamento.dart';
import '../features/totem/ponte/ponte_totem.dart';
import 'nativo/totem_nativo.dart';
import 'storage/armazenamento_local.dart';

/// Ponto único de montagem das dependências. Os testes trocam
/// [armazenamentoProvider] e [totemNativoProvider] por fakes.
final armazenamentoProvider = Provider<ArmazenamentoLocal>(
  (ref) => ArmazenamentoSeguro(),
);

final totemNativoProvider = Provider<TotemNativo>((ref) => TotemNativoCanal());

final configuracaoRepositoryProvider = Provider<ConfiguracaoRepository>(
  (ref) => ConfiguracaoRepository(ref.watch(armazenamentoProvider)),
);

final pagamentosPendentesRepositoryProvider =
    Provider<PagamentosPendentesRepository>(
      (ref) => PagamentosPendentesRepository(ref.watch(armazenamentoProvider)),
    );

final servicoPagamentoProvider = Provider<ServicoPagamento>(
  (ref) => ServicoPagamento(ref.watch(totemNativoProvider)),
);

final servicoImpressaoProvider = Provider<ServicoImpressao>(
  (ref) => ServicoImpressao(ref.watch(totemNativoProvider)),
);

/// Ponte JS <-> casca, única no app (guarda o "pagamento em andamento").
final ponteTotemProvider = Provider<PonteTotem>(
  (ref) => PonteTotem(
    nativo: ref.watch(totemNativoProvider),
    pendentes: ref.watch(pagamentosPendentesRepositoryProvider),
    pagamento: ref.watch(servicoPagamentoProvider),
    impressao: ref.watch(servicoImpressaoProvider),
  ),
);

/// Versão do app (`versao` da ponte e da Manutenção).
final versaoAppProvider = FutureProvider<String>((ref) async {
  try {
    final info = await PackageInfo.fromPlatform();
    return '${info.version}+${info.buildNumber}';
  } catch (_) {
    return '0.0.0';
  }
});
