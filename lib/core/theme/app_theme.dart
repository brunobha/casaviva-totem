import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_dimens.dart';
import 'app_text_styles.dart';

/// `ThemeData` único (claro) do app, montado a partir dos tokens de
/// [AppColors]/[AppDimens]. Só tema claro de propósito: o design da Casa
/// Viva usa fundo [AppColors.page] em todas as telas e o "escuro" só em
/// blocos pontuais (card escuro, tab bar, login) - não existe um modo
/// escuro alternativo pra manter.
///
/// A maior parte da aparência vem dos componentes de `core/widgets` (que já
/// aplicam os tokens); o tema cobre o que o Material desenha sozinho
/// (campos, seletor de data, indicador de pull-to-refresh, cursor).
class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final bordaCampo = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppDimens.radiusInput),
      borderSide: const BorderSide(color: AppColors.ink, width: 1.5),
    );
    final bordaErro = bordaCampo.copyWith(
      borderSide: const BorderSide(color: AppColors.erro, width: 1.5),
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      // Fixo em `standard` (em vez do padrão adaptativo do Flutter) pra
      // campo/botão terem sempre a mesma altura em qualquer plataforma.
      visualDensity: VisualDensity.standard,
      scaffoldBackgroundColor: AppColors.page,
      colorScheme: const ColorScheme.light(
        primary: AppColors.ink,
        onPrimary: AppColors.cream,
        secondary: AppColors.amber,
        onSecondary: AppColors.ink,
        surface: AppColors.cream,
        onSurface: AppColors.ink,
        onSurfaceVariant: AppColors.muted,
        error: AppColors.erro,
        onError: AppColors.cream,
        outline: AppColors.line,
      ),
      textTheme: GoogleFonts.interTextTheme().apply(
        bodyColor: AppColors.ink,
        displayColor: AppColors.ink,
      ),
      fontFamily: GoogleFonts.inter().fontFamily,
    );

    return base.copyWith(
      inputDecorationTheme: InputDecorationTheme(
        filled: false,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        constraints: const BoxConstraints(minHeight: AppDimens.inputHeight),
        border: bordaCampo,
        enabledBorder: bordaCampo,
        focusedBorder: bordaCampo.copyWith(
          borderSide: const BorderSide(color: AppColors.ink, width: 2),
        ),
        errorBorder: bordaErro,
        focusedErrorBorder: bordaErro,
        hintStyle: AppTextStyles.corpo(tamanho: 16, cor: AppColors.muted),
        errorStyle: AppTextStyles.corpo(tamanho: 13, cor: AppColors.erro),
        errorMaxLines: 3,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.ink,
        selectionHandleColor: AppColors.amber,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.ink,
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: AppColors.cream,
        headerBackgroundColor: AppColors.ink,
        headerForegroundColor: AppColors.cream,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusCardLg),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.cream,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.line,
        space: 1,
        thickness: 1,
      ),
    );
  }
}
