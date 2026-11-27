import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimens.dart';
import '../theme/app_icons.dart';
import '../theme/app_text_styles.dart';
import 'app_shimmer.dart';

/// Variante visual de [AppButton].
enum AppButtonVariante {
  /// Pílula âmbar com o rótulo à esquerda e um círculo escuro com ícone
  /// (seta ↗ por padrão) à direita - a ação principal da tela.
  primario,

  /// Pílula transparente com contorno escuro 1.5px e rótulo centralizado -
  /// ação secundária (Sair, Cancelar, Tentar novamente).
  contorno,

  /// Mesmo [contorno], mas com borda/texto creme translúcido, pra usar
  /// dentro de um card escuro ("Ver minha escala").
  contornoSobreEscuro,
}

/// Botão padrão do app, nas três formas que o design usa (ver
/// [AppButtonVariante]). Um componente só (em vez de um widget por variante)
/// pra loading/desabilitado/acessibilidade se comportarem igual em todas.
///
/// [loading] mostra uma tarja shimmer no lugar do conteúdo (ver
/// [AppButtonLoading]) e desabilita o botão automaticamente, mesmo que
/// [onPressed] não seja nulo - evita duplo envio sem depender de quem chama
/// lembrar de travar o botão também. Altura mínima sempre >= 44px (alvo de
/// toque do design).
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variante = AppButtonVariante.primario,
    this.icone,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariante variante;

  /// No [AppButtonVariante.primario], o ícone do círculo escuro (padrão
  /// [AppIcons.seta]); nas variantes de contorno, um ícone opcional depois
  /// do rótulo (ex.: [AppIcons.seguir]).
  final IconData? icone;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final habilitado = onPressed != null && !loading;
    final primario = variante == AppButtonVariante.primario;
    final sobreEscuro = variante == AppButtonVariante.contornoSobreEscuro;
    final corTexto = sobreEscuro ? AppColors.cream : AppColors.ink;

    final conteudo = primario
        ? Padding(
            padding: const EdgeInsets.only(left: 24, right: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.display(
                      tamanho: 17,
                      peso: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ExcludeSemantics(
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: AppColors.ink,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icone ?? AppIcons.seta,
                      size: 20,
                      weight: 600,
                      color: AppColors.amber,
                    ),
                  ),
                ),
              ],
            ),
          )
        : Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.botao(tamanho: 15, cor: corTexto),
                  ),
                ),
                if (icone != null) ...[
                  const SizedBox(width: 8),
                  ExcludeSemantics(
                    child: Icon(icone, size: 18, color: corTexto),
                  ),
                ],
              ],
            ),
          );

    return Opacity(
      opacity: habilitado || loading ? 1 : 0.5,
      child: Material(
        color: primario ? AppColors.amber : Colors.transparent,
        shape: StadiumBorder(
          side: primario
              ? BorderSide.none
              : BorderSide(
                  color: sobreEscuro
                      ? AppColors.cream.withValues(alpha: 0.45)
                      : AppColors.ink,
                  width: 1.5,
                ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: habilitado ? onPressed : null,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: primario ? 56 : 48,
              minWidth: AppDimens.touch,
            ),
            child: Center(
              widthFactor: 1,
              child: AppButtonLoading(loading: loading, child: conteudo),
            ),
          ),
        ),
      ),
    );
  }
}
