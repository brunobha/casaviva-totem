// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totem_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ViewModel do Totem: prepara o aparelho (modo cliente, destravar), monta
/// o contexto da ponte e decide quando recarregar a página (nova tentativa
/// a cada [intervaloNovaTentativa] quando indisponível, e depois de
/// [limiteInatividade] sem toque, desde que não haja pagamento aberto).

@ProviderFor(TotemViewModel)
final totemViewModelProvider = TotemViewModelProvider._();

/// ViewModel do Totem: prepara o aparelho (modo cliente, destravar), monta
/// o contexto da ponte e decide quando recarregar a página (nova tentativa
/// a cada [intervaloNovaTentativa] quando indisponível, e depois de
/// [limiteInatividade] sem toque, desde que não haja pagamento aberto).
final class TotemViewModelProvider
    extends $NotifierProvider<TotemViewModel, TotemState> {
  /// ViewModel do Totem: prepara o aparelho (modo cliente, destravar), monta
  /// o contexto da ponte e decide quando recarregar a página (nova tentativa
  /// a cada [intervaloNovaTentativa] quando indisponível, e depois de
  /// [limiteInatividade] sem toque, desde que não haja pagamento aberto).
  TotemViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'totemViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$totemViewModelHash();

  @$internal
  @override
  TotemViewModel create() => TotemViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TotemState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TotemState>(value),
    );
  }
}

String _$totemViewModelHash() => r'731034d9d05c87392adc4d9b0581f21c91249eb4';

/// ViewModel do Totem: prepara o aparelho (modo cliente, destravar), monta
/// o contexto da ponte e decide quando recarregar a página (nova tentativa
/// a cada [intervaloNovaTentativa] quando indisponível, e depois de
/// [limiteInatividade] sem toque, desde que não haja pagamento aberto).

abstract class _$TotemViewModel extends $Notifier<TotemState> {
  TotemState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TotemState, TotemState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TotemState, TotemState>,
              TotemState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
