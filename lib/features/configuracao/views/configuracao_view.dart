import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_logo.dart';
import '../../../data/models/totem_config.dart';
import '../viewmodels/configuracao_atual.dart';
import '../viewmodels/configuracao_viewmodel.dart';

/// Tela de Configuração: aparece sozinha no primeiro uso (totem sem
/// configuração) e pela Manutenção ("Reconfigurar", [edicao]).
class ConfiguracaoView extends ConsumerStatefulWidget {
  const ConfiguracaoView({super.key, this.edicao = false});

  /// Aberta pela Manutenção: campos preenchidos, PIN em branco mantém o
  /// atual e, ao salvar, a tela fecha.
  final bool edicao;

  @override
  ConsumerState<ConfiguracaoView> createState() => _ConfiguracaoViewState();
}

class _ConfiguracaoViewState extends ConsumerState<ConfiguracaoView> {
  final _url = TextEditingController();
  final _pin = TextEditingController();
  final _pinConfirmacao = TextEditingController();
  final _empresa = TextEditingController();
  final _endereco = TextEditingController();
  final _cnpjEstab = TextEditingController();
  final _cnpjAutomacao = TextEditingController();
  final _operador = TextEditingController();
  final _funcionario = TextEditingController();
  bool _simular = false;
  String _marca = TotemConfig.marcaCasaViva;

  @override
  void initState() {
    super.initState();
    final TotemConfig? atual = ref.read(configuracaoAtualProvider).value;
    if (widget.edicao && atual != null) {
      _url.text = atual.url;
      _empresa.text = atual.empresaSitef;
      _endereco.text = atual.enderecoSitef;
      _cnpjEstab.text = atual.cnpjEstabelecimento;
      _cnpjAutomacao.text = atual.cnpjAutomacao;
      _operador.text = atual.operador;
      _funcionario.text = atual.idFuncionarioClover;
      _simular = atual.simular;
      _marca = atual.marca;
    }
  }

  @override
  void dispose() {
    for (final c in [
      _url,
      _pin,
      _pinConfirmacao,
      _empresa,
      _endereco,
      _cnpjEstab,
      _cnpjAutomacao,
      _operador,
      _funcionario,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _salvar() {
    FocusScope.of(context).unfocus();
    ref
        .read(configuracaoViewModelProvider.notifier)
        .salvar(
          FormConfiguracao(
            url: _url.text,
            pin: _pin.text,
            pinConfirmacao: _pinConfirmacao.text,
            empresaSitef: _empresa.text,
            enderecoSitef: _endereco.text,
            cnpjEstabelecimento: _cnpjEstab.text,
            cnpjAutomacao: _cnpjAutomacao.text,
            operador: _operador.text,
            idFuncionarioClover: _funcionario.text,
            simular: _simular,
            marca: _marca,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final estado = ref.watch(configuracaoViewModelProvider);
    ref.listen(configuracaoViewModelProvider, (anterior, atual) {
      if (atual.salvo && !(anterior?.salvo ?? false) && widget.edicao) {
        Navigator.of(context).pop();
      }
    });

    Widget campo(
      String rotulo,
      TextEditingController controller,
      String chave, {
      String? dica,
      bool numerico = false,
      bool senha = false,
    }) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(rotulo, style: AppTextStyles.campoRotulo()),
            const SizedBox(height: 6),
            TextField(
              controller: controller,
              obscureText: senha,
              keyboardType: numerico ? TextInputType.number : null,
              inputFormatters: numerico
                  ? [FilteringTextInputFormatter.digitsOnly]
                  : null,
              style: AppTextStyles.corpo(tamanho: 16),
              decoration: InputDecoration(
                hintText: dica,
                errorText: estado.erros[chave],
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.all(AppDimens.gutter * 2),
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: AppLogo(altura: 48),
                ),
                const SizedBox(height: 32),
                Text(
                  'CONFIGURAÇÃO DO TOTEM',
                  style: AppTextStyles.rotulo(cor: AppColors.amberText),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.edicao ? 'Reconfigurar' : 'Primeiro uso',
                  style: AppTextStyles.titulo(tamanho: 40),
                ),
                const SizedBox(height: 32),
                Text('Marca do totem', style: AppTextStyles.campoRotulo()),
                const SizedBox(height: 6),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: TotemConfig.marcaCasaViva,
                      label: Text('Casa Viva (dízimos)'),
                    ),
                    ButtonSegment(
                      value: TotemConfig.marcaRuah,
                      label: Text('Ruah Cafeteria'),
                    ),
                  ],
                  selected: {_marca},
                  showSelectedIcon: false,
                  onSelectionChanged: (v) => setState(() => _marca = v.first),
                ),
                const SizedBox(height: 16),
                campo(
                  'Endereço do totem',
                  _url,
                  'url',
                  dica: 'https://cafeteria.exemplo.com.br/totem/...',
                ),
                campo(
                  widget.edicao
                      ? 'Novo PIN de manutenção (em branco mantém o atual)'
                      : 'PIN de manutenção (4 a 8 números)',
                  _pin,
                  'pin',
                  numerico: true,
                  senha: true,
                ),
                campo(
                  'Confirme o PIN',
                  _pinConfirmacao,
                  'pinConfirmacao',
                  numerico: true,
                  senha: true,
                ),
                const SizedBox(height: 8),
                Text('SITEF', style: AppTextStyles.rotulo()),
                const SizedBox(height: 12),
                campo('Empresa SiTef', _empresa, 'empresaSitef'),
                campo(
                  'Endereço do SiTef (IP ou host)',
                  _endereco,
                  'enderecoSitef',
                ),
                campo(
                  'CNPJ do estabelecimento',
                  _cnpjEstab,
                  'cnpjEstabelecimento',
                  numerico: true,
                ),
                campo(
                  'CNPJ da automação',
                  _cnpjAutomacao,
                  'cnpjAutomacao',
                  numerico: true,
                ),
                campo('Operador', _operador, 'operador', dica: '0001'),
                const SizedBox(height: 8),
                Text('CLOVER', style: AppTextStyles.rotulo()),
                const SizedBox(height: 12),
                campo(
                  'Funcionário para destravar (opcional)',
                  _funcionario,
                  'idFuncionarioClover',
                  dica: 'Usado só se o funcionário padrão não existir',
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _simular,
                  activeThumbColor: AppColors.amber,
                  onChanged: (v) => setState(() => _simular = v),
                  title: Text(
                    'Simular pagamento e impressão',
                    style: AppTextStyles.itemLista(),
                  ),
                  subtitle: Text(
                    'Aprovação falsa e impressão só no log. Use apenas em testes.',
                    style: AppTextStyles.corpo(
                      tamanho: 13,
                      cor: AppColors.muted,
                    ),
                  ),
                ),
                if (estado.erro != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    estado.erro!,
                    style: AppTextStyles.corpo(cor: AppColors.erro),
                  ),
                ],
                const SizedBox(height: 24),
                AppButton(
                  label: 'Salvar e abrir o totem',
                  loading: estado.salvando,
                  onPressed: _salvar,
                ),
                if (widget.edicao) ...[
                  const SizedBox(height: 12),
                  AppButton(
                    label: 'Cancelar',
                    variante: AppButtonVariante.contorno,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
