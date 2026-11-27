import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../configuracao/views/configuracao_view.dart';
import '../../totem/viewmodels/totem_viewmodel.dart';
import '../viewmodels/manutencao_viewmodel.dart';

/// Tela de Manutenção (5 toques no canto + PIN): testes do aparelho,
/// reconfiguração e saída do app.
class ManutencaoView extends ConsumerWidget {
  const ManutencaoView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estado = ref.watch(manutencaoViewModelProvider);
    final totem = ref.watch(totemViewModelProvider);
    final vm = ref.read(manutencaoViewModelProvider.notifier);
    final aparelho = estado.aparelho;

    Widget linha(String rotulo, String valor) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(rotulo.toUpperCase(), style: AppTextStyles.rotulo()),
          ),
          Text(valor, style: AppTextStyles.corpo(peso: FontWeight.w600)),
        ],
      ),
    );

    Widget acao(String rotulo, IconData icone, VoidCallback? onPressed) =>
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: AppButton(
            label: rotulo,
            icone: icone,
            variante: AppButtonVariante.contorno,
            onPressed: estado.ocupado ? null : onPressed,
          ),
        );

    String simNao(bool? v) => v == null ? '-' : (v ? 'Sim' : 'Não');

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.all(AppDimens.gutter * 2),
              children: [
                Text(
                  'TOTEM CASA VIVA',
                  style: AppTextStyles.rotulo(cor: AppColors.amberText),
                ),
                const SizedBox(height: 8),
                Text('Manutenção', style: AppTextStyles.titulo(tamanho: 40)),
                const SizedBox(height: 24),
                linha('Versão', totem.versao),
                linha('Simulado', simNao(totem.simulado)),
                linha('Clover', simNao(aparelho?.clover)),
                linha('Kiosk', simNao(aparelho?.kiosk)),
                linha('Modo cliente', simNao(aparelho?.modoCliente)),
                linha('Impressora', simNao(aparelho?.impressoraOk)),
                linha('Aparelho', aparelho?.idAparelho ?? '-'),
                linha(
                  'Modelo',
                  aparelho == null
                      ? '-'
                      : '${aparelho.modelo} (Android ${aparelho.versaoAndroid})',
                ),
                linha('Pagamentos pendentes', '${estado.pendentes}'),
                const SizedBox(height: 24),
                if (estado.mensagem != null) ...[
                  Text(estado.mensagem!, style: AppTextStyles.corpo()),
                  const SizedBox(height: 16),
                ],
                acao('Recarregar a página', AppIcons.atualizar, () {
                  vm.recarregar();
                  vm.voltarAoTotem();
                  Navigator.of(context).pop();
                }),
                acao(
                  'Alternar modo cliente',
                  AppIcons.modoCliente,
                  vm.alternarModoCliente,
                ),
                acao('Testar impressão', AppIcons.imprimir, vm.testarImpressao),
                acao(
                  'Testar pagamento R\$ 0,01 (débito)',
                  AppIcons.pagar,
                  () => vm.testarPagamento('debito'),
                ),
                acao(
                  'Testar pagamento R\$ 0,01 (Pix)',
                  AppIcons.pagar,
                  () => vm.testarPagamento('pix'),
                ),
                acao('Reconfigurar', AppIcons.configurar, () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ConfiguracaoView(edicao: true),
                    ),
                  );
                  vm.aplicarNovaConfiguracao();
                }),
                acao('Sair do app', AppIcons.sair, vm.sair),
                const SizedBox(height: 12),
                AppButton(
                  label: 'Voltar ao totem',
                  icone: AppIcons.voltar,
                  loading: estado.ocupado,
                  onPressed: () {
                    vm.voltarAoTotem();
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
