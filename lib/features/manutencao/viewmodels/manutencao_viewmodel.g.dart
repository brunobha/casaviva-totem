// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manutencao_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ViewModel da Manutenção: ações do técnico sobre o aparelho. O teste de
/// pagamento usa o mesmo [servicoPagamentoProvider] da ponte, mas não entra
/// na lista de pendentes (não é venda).

@ProviderFor(ManutencaoViewModel)
final manutencaoViewModelProvider = ManutencaoViewModelProvider._();

/// ViewModel da Manutenção: ações do técnico sobre o aparelho. O teste de
/// pagamento usa o mesmo [servicoPagamentoProvider] da ponte, mas não entra
/// na lista de pendentes (não é venda).
final class ManutencaoViewModelProvider
    extends $NotifierProvider<ManutencaoViewModel, ManutencaoState> {
  /// ViewModel da Manutenção: ações do técnico sobre o aparelho. O teste de
  /// pagamento usa o mesmo [servicoPagamentoProvider] da ponte, mas não entra
  /// na lista de pendentes (não é venda).
  ManutencaoViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'manutencaoViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$manutencaoViewModelHash();

  @$internal
  @override
  ManutencaoViewModel create() => ManutencaoViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ManutencaoState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ManutencaoState>(value),
    );
  }
}

String _$manutencaoViewModelHash() =>
    r'659467c575c2feabe42179c6cd8447f0f460c47f';

/// ViewModel da Manutenção: ações do técnico sobre o aparelho. O teste de
/// pagamento usa o mesmo [servicoPagamentoProvider] da ponte, mas não entra
/// na lista de pendentes (não é venda).

abstract class _$ManutencaoViewModel extends $Notifier<ManutencaoState> {
  ManutencaoState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ManutencaoState, ManutencaoState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ManutencaoState, ManutencaoState>,
              ManutencaoState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
