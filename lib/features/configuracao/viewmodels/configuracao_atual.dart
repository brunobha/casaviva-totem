import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers.dart';
import '../../../data/models/totem_config.dart';

part 'configuracao_atual.g.dart';

/// Configuração em uso no aparelho (nulo = ainda não configurado). A raiz
/// do app observa este provider para decidir entre Configuração e Totem.
@Riverpod(keepAlive: true)
class ConfiguracaoAtual extends _$ConfiguracaoAtual {
  @override
  Future<TotemConfig?> build() =>
      ref.read(configuracaoRepositoryProvider).carregar();

  /// Troca a configuração em memória (o ViewModel já gravou).
  void definir(TotemConfig config) => state = AsyncData(config);
}
