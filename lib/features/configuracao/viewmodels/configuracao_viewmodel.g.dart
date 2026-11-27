// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'configuracao_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ViewModel da Configuração inicial (e da reconfiguração pela
/// Manutenção). Valida o formulário, grava e publica a nova configuração em
/// [ConfiguracaoAtual]. Na reconfiguração, PIN em branco mantém o atual.

@ProviderFor(ConfiguracaoViewModel)
final configuracaoViewModelProvider = ConfiguracaoViewModelProvider._();

/// ViewModel da Configuração inicial (e da reconfiguração pela
/// Manutenção). Valida o formulário, grava e publica a nova configuração em
/// [ConfiguracaoAtual]. Na reconfiguração, PIN em branco mantém o atual.
final class ConfiguracaoViewModelProvider
    extends $NotifierProvider<ConfiguracaoViewModel, ConfiguracaoState> {
  /// ViewModel da Configuração inicial (e da reconfiguração pela
  /// Manutenção). Valida o formulário, grava e publica a nova configuração em
  /// [ConfiguracaoAtual]. Na reconfiguração, PIN em branco mantém o atual.
  ConfiguracaoViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'configuracaoViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$configuracaoViewModelHash();

  @$internal
  @override
  ConfiguracaoViewModel create() => ConfiguracaoViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConfiguracaoState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConfiguracaoState>(value),
    );
  }
}

String _$configuracaoViewModelHash() =>
    r'1495c03c31f39168228718ae6258ee619c114fb7';

/// ViewModel da Configuração inicial (e da reconfiguração pela
/// Manutenção). Valida o formulário, grava e publica a nova configuração em
/// [ConfiguracaoAtual]. Na reconfiguração, PIN em branco mantém o atual.

abstract class _$ConfiguracaoViewModel extends $Notifier<ConfiguracaoState> {
  ConfiguracaoState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ConfiguracaoState, ConfiguracaoState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ConfiguracaoState, ConfiguracaoState>,
              ConfiguracaoState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
