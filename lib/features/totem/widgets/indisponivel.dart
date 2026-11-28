import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/totem_config.dart';
import '../viewmodels/totem_viewmodel.dart';

/// Tela nativa mostrada quando a interface web não carrega. Tenta de novo
/// sozinha (a cada `TotemViewModel.intervaloNovaTentativa`); o botão só
/// adianta a próxima tentativa. Segue a marca escolhida na Configuração.
class Indisponivel extends StatelessWidget {
  const Indisponivel({
    super.key,
    required this.onTentarAgora,
    this.marca = TotemConfig.marcaCasaViva,
  });

  final VoidCallback onTentarAgora;
  final String marca;

  @override
  Widget build(BuildContext context) {
    final tema = marca == TotemConfig.marcaRuah
        ? _TemaIndisponivel.ruah()
        : _TemaIndisponivel.casaViva();
    final segundos = TotemViewModel.intervaloNovaTentativa.inSeconds;

    return ColoredBox(
      color: tema.fundo,
      child: LayoutBuilder(
        builder: (context, limites) {
          // Celular estreito: margem e título menores para nenhuma palavra
          // ser quebrada no meio.
          final margem = limites.maxWidth < 600 ? 32.0 : 64.0;
          final largura = limites.maxWidth - margem * 2;
          final tamanhoTitulo = (largura / 9).clamp(28.0, 64.0);

          return Padding(
            padding: EdgeInsets.all(margem),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  tema.logo,
                  height: tema.alturaLogo,
                  fit: BoxFit.contain,
                  semanticLabel: tema.nome,
                ),
                const SizedBox(height: 40),
                Row(
                  children: [
                    Icon(AppIcons.semConexao, color: tema.acento, size: 28),
                    const SizedBox(width: 10),
                    Text(
                      'TOTEM',
                      style: AppTextStyles.rotulo(
                        tamanho: 14,
                        cor: tema.acento,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Temporariamente',
                    style: tema.titulo(tamanhoTitulo),
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'indisponível',
                    style: tema.destaque(tamanhoTitulo),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Estamos reconectando. Tentamos de novo a cada $segundos '
                  'segundos.',
                  style: AppTextStyles.corpo(tamanho: 20, cor: tema.textoApoio),
                ),
                const SizedBox(height: 40),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: tema.botaoFundo,
                    foregroundColor: tema.botaoTexto,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 18,
                    ),
                    shape: const StadiumBorder(),
                  ),
                  onPressed: onTentarAgora,
                  icon: const Icon(AppIcons.atualizar),
                  label: Text(
                    'Tentar agora',
                    style: AppTextStyles.botao(
                      tamanho: 18,
                      cor: tema.botaoTexto,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Cores, fontes e logo de cada marca (as mesmas da interface web de cada
/// totem).
class _TemaIndisponivel {
  const _TemaIndisponivel({
    required this.nome,
    required this.logo,
    required this.alturaLogo,
    required this.fundo,
    required this.texto,
    required this.textoApoio,
    required this.acento,
    required this.destaqueCor,
    required this.botaoFundo,
    required this.botaoTexto,
    required this.titulo,
    required this.destaque,
  });

  final String nome;
  final String logo;
  final double alturaLogo;
  final Color fundo;
  final Color texto;
  final Color textoApoio;
  final Color acento;
  final Color destaqueCor;
  final Color botaoFundo;
  final Color botaoTexto;
  final TextStyle Function(double tamanho) titulo;
  final TextStyle Function(double tamanho) destaque;

  factory _TemaIndisponivel.casaViva() => _TemaIndisponivel(
    nome: 'Casa Viva',
    logo: 'assets/images/logo-casaviva-branca.png',
    alturaLogo: 56,
    fundo: AppColors.ink,
    texto: AppColors.cream,
    textoApoio: AppColors.onDarkSoft,
    acento: AppColors.amber,
    destaqueCor: AppColors.amber,
    botaoFundo: AppColors.amber,
    botaoTexto: AppColors.ink,
    titulo: (t) => AppTextStyles.titulo(tamanho: t, cor: AppColors.cream),
    destaque: (t) =>
        AppTextStyles.destaque(tamanhoTitulo: t, cor: AppColors.amber),
  );

  /// Paleta da Ruah Cafeteria (tokens do `app.css` do casaviva-cafeteria):
  /// creme de fundo, verde-petróleo no texto e vinho no destaque.
  factory _TemaIndisponivel.ruah() {
    const tinta = Color(0xFF0E3431);
    const papel = Color(0xFFF7F5E8);
    const vinho = Color(0xFF772224);
    const pedra = Color(0xFF4F605A);
    return _TemaIndisponivel(
      nome: 'Ruah Cafeteria',
      logo: 'assets/images/logo-ruah.png',
      alturaLogo: 120,
      fundo: papel,
      texto: tinta,
      textoApoio: pedra,
      acento: vinho,
      destaqueCor: vinho,
      botaoFundo: tinta,
      botaoTexto: papel,
      titulo: (t) => GoogleFonts.montserrat(
        fontSize: t,
        fontWeight: FontWeight.w800,
        height: 1.05,
        letterSpacing: -0.03 * t,
        color: tinta,
      ),
      destaque: (t) =>
          GoogleFonts.yellowtail(fontSize: t * 1.15, height: 1.1, color: vinho),
    );
  }
}
