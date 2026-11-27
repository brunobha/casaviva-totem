import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_logo.dart';
import '../viewmodels/totem_viewmodel.dart';

/// Tela nativa mostrada quando a interface web não carrega. Tenta de novo
/// sozinha (a cada `TotemViewModel.intervaloNovaTentativa`); o botão só
/// adianta a próxima tentativa.
class Indisponivel extends StatelessWidget {
  const Indisponivel({super.key, required this.onTentarAgora});

  final VoidCallback onTentarAgora;

  @override
  Widget build(BuildContext context) {
    final segundos = TotemViewModel.intervaloNovaTentativa.inSeconds;
    return ColoredBox(
      color: AppColors.ink,
      child: Padding(
        padding: const EdgeInsets.all(64),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppLogo(sobreEscuro: true, altura: 64),
            const SizedBox(height: 64),
            const Icon(AppIcons.semConexao, color: AppColors.amber, size: 56),
            const SizedBox(height: 24),
            Text(
              'TOTEM',
              style: AppTextStyles.rotulo(tamanho: 14, cor: AppColors.amber),
            ),
            const SizedBox(height: 12),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Temporariamente ',
                    style: AppTextStyles.titulo(
                      tamanho: 64,
                      cor: AppColors.cream,
                    ),
                  ),
                  TextSpan(
                    text: 'indisponível',
                    style: AppTextStyles.destaque(
                      tamanhoTitulo: 64,
                      cor: AppColors.amber,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Estamos reconectando. Tentamos de novo a cada $segundos '
              'segundos.',
              style: AppTextStyles.corpo(
                tamanho: 22,
                cor: AppColors.onDarkSoft,
              ),
            ),
            const SizedBox(height: 40),
            TextButton.icon(
              onPressed: onTentarAgora,
              icon: const Icon(AppIcons.atualizar, color: AppColors.cream),
              label: Text(
                'Tentar agora',
                style: AppTextStyles.botao(tamanho: 20, cor: AppColors.cream),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
