import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers.dart';
import '../../../data/models/totem_config.dart';
import 'configuracao_atual.dart';

part 'configuracao_viewmodel.freezed.dart';
part 'configuracao_viewmodel.g.dart';

/// Valores digitados no formulário de Configuração, antes de validar.
class FormConfiguracao {
  const FormConfiguracao({
    required this.url,
    required this.pin,
    required this.pinConfirmacao,
    this.empresaSitef = '',
    this.enderecoSitef = '',
    this.cnpjEstabelecimento = '',
    this.cnpjAutomacao = '',
    this.operador = '',
    this.idFuncionarioClover = '',
    this.simular = false,
    this.marca = TotemConfig.marcaCasaViva,
  });

  final String url;
  final String pin;
  final String pinConfirmacao;
  final String empresaSitef;
  final String enderecoSitef;
  final String cnpjEstabelecimento;
  final String cnpjAutomacao;
  final String operador;
  final String idFuncionarioClover;
  final bool simular;
  final String marca;
}

/// Estado da tela de Configuração.
@freezed
abstract class ConfiguracaoState with _$ConfiguracaoState {
  const factory ConfiguracaoState({
    @Default(false) bool salvando,

    /// Erro por campo (`url`, `pin`, `pinConfirmacao`, `empresaSitef`,
    /// `enderecoSitef`, `cnpjEstabelecimento`, `cnpjAutomacao`).
    @Default(<String, String>{}) Map<String, String> erros,

    /// Falha ao gravar no aparelho.
    String? erro,

    /// Gravou com sucesso (a tela fecha ou a raiz troca para o Totem).
    @Default(false) bool salvo,
  }) = _ConfiguracaoState;
}

/// ViewModel da Configuração inicial (e da reconfiguração pela
/// Manutenção). Valida o formulário, grava e publica a nova configuração em
/// [ConfiguracaoAtual]. Na reconfiguração, PIN em branco mantém o atual.
@riverpod
class ConfiguracaoViewModel extends _$ConfiguracaoViewModel {
  @override
  ConfiguracaoState build() => const ConfiguracaoState();

  static final _pinValido = RegExp(r'^\d{4,8}$');

  Future<void> salvar(FormConfiguracao form) async {
    if (state.salvando) return;
    final atual = ref.read(configuracaoAtualProvider).value;
    final erros = validar(form, temPinAtual: atual != null);
    if (erros.isNotEmpty) {
      state = state.copyWith(erros: erros, erro: null, salvo: false);
      return;
    }

    final config = TotemConfig(
      url: form.url.trim(),
      pin: form.pin.isEmpty && atual != null ? atual.pin : form.pin,
      empresaSitef: form.empresaSitef.trim(),
      enderecoSitef: form.enderecoSitef.trim(),
      cnpjEstabelecimento: _digitos(form.cnpjEstabelecimento),
      cnpjAutomacao: _digitos(form.cnpjAutomacao),
      operador: form.operador.trim().isEmpty ? '0001' : form.operador.trim(),
      idFuncionarioClover: form.idFuncionarioClover.trim(),
      simular: form.simular,
      marca: form.marca,
    );

    state = state.copyWith(salvando: true, erros: const {}, erro: null);
    try {
      await ref.read(configuracaoRepositoryProvider).salvar(config);
      if (!ref.mounted) return;
      ref.read(configuracaoAtualProvider.notifier).definir(config);
      state = state.copyWith(salvando: false, salvo: true);
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        salvando: false,
        erro: 'Não foi possível salvar a configuração: $e',
      );
    }
  }

  /// Regras do formulário; devolve os erros por campo (vazio = válido).
  static Map<String, String> validar(
    FormConfiguracao form, {
    required bool temPinAtual,
  }) {
    final erros = <String, String>{};

    final uri = Uri.tryParse(form.url.trim());
    if (uri == null ||
        !(uri.scheme == 'https' || uri.scheme == 'http') ||
        uri.host.isEmpty) {
      erros['url'] = 'Informe o endereço completo (https://...).';
    }

    if (!temPinAtual || form.pin.isNotEmpty) {
      if (!_pinValido.hasMatch(form.pin)) {
        erros['pin'] = 'O PIN deve ter de 4 a 8 números.';
      } else if (form.pin != form.pinConfirmacao) {
        erros['pinConfirmacao'] = 'A confirmação não confere com o PIN.';
      }
    }

    final sitefObrigatorio = !form.simular;
    if (sitefObrigatorio && form.empresaSitef.trim().isEmpty) {
      erros['empresaSitef'] = 'Informe o código da empresa no SiTef.';
    }
    if (sitefObrigatorio && form.enderecoSitef.trim().isEmpty) {
      erros['enderecoSitef'] = 'Informe o endereço do SiTef.';
    }
    for (final campo in const ['cnpjEstabelecimento', 'cnpjAutomacao']) {
      final valor = _digitos(
        campo == 'cnpjEstabelecimento'
            ? form.cnpjEstabelecimento
            : form.cnpjAutomacao,
      );
      if ((sitefObrigatorio || valor.isNotEmpty) && valor.length != 14) {
        erros[campo] = 'O CNPJ deve ter 14 números.';
      }
    }
    return erros;
  }

  static String _digitos(String texto) => texto.replaceAll(RegExp(r'\D'), '');
}
