// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'configuracao_atual.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Configuração em uso no aparelho (nulo = ainda não configurado). A raiz
/// do app observa este provider para decidir entre Configuração e Totem.

@ProviderFor(ConfiguracaoAtual)
final configuracaoAtualProvider = ConfiguracaoAtualProvider._();

/// Configuração em uso no aparelho (nulo = ainda não configurado). A raiz
/// do app observa este provider para decidir entre Configuração e Totem.
final class ConfiguracaoAtualProvider
    extends $AsyncNotifierProvider<ConfiguracaoAtual, TotemConfig?> {
  /// Configuração em uso no aparelho (nulo = ainda não configurado). A raiz
  /// do app observa este provider para decidir entre Configuração e Totem.
  ConfiguracaoAtualProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'configuracaoAtualProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$configuracaoAtualHash();

  @$internal
  @override
  ConfiguracaoAtual create() => ConfiguracaoAtual();
}

String _$configuracaoAtualHash() => r'236d4bc9d92d6b434a4cdda44dd8722fcc2fc259';

/// Configuração em uso no aparelho (nulo = ainda não configurado). A raiz
/// do app observa este provider para decidir entre Configuração e Totem.

abstract class _$ConfiguracaoAtual extends $AsyncNotifier<TotemConfig?> {
  FutureOr<TotemConfig?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<TotemConfig?>, TotemConfig?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TotemConfig?>, TotemConfig?>,
              AsyncValue<TotemConfig?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
