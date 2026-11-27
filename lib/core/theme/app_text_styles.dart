import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Estilos de texto centralizados do design (via `google_fonts`), pra
/// nenhuma tela montar um `GoogleFonts.*` avulso com tamanho/tracking
/// "parecido". Quatro famílias, cada uma com papel fixo (mesmo critério do
/// `design-tokens.css`):
///
/// - Archivo (600-800): títulos, nomes em card, botões, itens de lista.
/// - Inter: corpo de texto e campos de formulário.
/// - Instrument Serif itálico: só a palavra de destaque do título
///   ([destaque], usada por `AppTitulo`).
/// - JetBrains Mono 500: rótulos em caixa alta ([rotulo]) - quem usa deve
///   passar o texto já em maiúsculas (`toUpperCase()`), o `TextStyle` não
///   transforma caixa.
///
/// O `letterSpacing` do CSS vem em `em`; aqui é convertido pra pixels
/// (`em * fontSize`), que é o que o Flutter espera.
class AppTextStyles {
  AppTextStyles._();

  /// Título de tela: Archivo 800, tracking -0.045em.
  static TextStyle titulo({double tamanho = 46, Color cor = AppColors.ink}) =>
      GoogleFonts.archivo(
        fontSize: tamanho,
        fontWeight: FontWeight.w800,
        height: 0.98,
        letterSpacing: -0.045 * tamanho,
        color: cor,
      );

  /// Palavra de destaque do título: Instrument Serif itálico, 1.17x o
  /// tamanho do título (mesma proporção do `.cv-title em`).
  static TextStyle destaque({
    double tamanhoTitulo = 46,
    Color cor = AppColors.amberTextLarge,
  }) {
    final tamanho = tamanhoTitulo * 1.17;
    return GoogleFonts.instrumentSerif(
      fontSize: tamanho,
      fontStyle: FontStyle.italic,
      fontWeight: FontWeight.w400,
      height: 0.98 * tamanhoTitulo / tamanho,
      letterSpacing: -0.02 * tamanho,
      color: cor,
    );
  }

  /// Rótulo mono em caixa alta (eyebrow): JetBrains Mono 500, 11px,
  /// tracking 0.08em.
  static TextStyle rotulo({double tamanho = 11, Color cor = AppColors.muted}) =>
      GoogleFonts.jetBrainsMono(
        fontSize: tamanho,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.08 * tamanho,
        height: 1.3,
        color: cor,
      );

  /// Texto em Archivo com peso/tamanho livres - nomes em card, itens de
  /// lista, botões, links sublinhados.
  static TextStyle display({
    required double tamanho,
    FontWeight peso = FontWeight.w600,
    double tracking = 0,
    double? altura,
    Color cor = AppColors.ink,
    TextDecoration? decoracao,
  }) => GoogleFonts.archivo(
    fontSize: tamanho,
    fontWeight: peso,
    letterSpacing: tracking * tamanho,
    height: altura,
    color: cor,
    decoration: decoracao,
    decorationColor: cor,
  );

  /// Nome em card de lista (evento, escala, visitante): Archivo 800, 19px.
  static TextStyle cardTitulo({
    double tamanho = 19,
    Color cor = AppColors.ink,
  }) => display(
    tamanho: tamanho,
    peso: FontWeight.w800,
    tracking: -0.03,
    altura: 1.1,
    cor: cor,
  );

  /// Número grande do dia num card de data (30px).
  static TextStyle diaGrande({Color cor = AppColors.ink}) => display(
    tamanho: 30,
    peso: FontWeight.w800,
    tracking: -0.04,
    altura: 1,
    cor: cor,
  );

  /// Item de lista em card claro (links do Perfil, ministérios): Archivo 600,
  /// 17px.
  static TextStyle itemLista({Color cor = AppColors.ink}) =>
      display(tamanho: 17, tracking: -0.01, cor: cor);

  /// Texto de botão (Archivo 600, 16px).
  static TextStyle botao({double tamanho = 16, Color cor = AppColors.ink}) =>
      display(tamanho: tamanho, cor: cor);

  /// Corpo de texto (Inter).
  static TextStyle corpo({
    double tamanho = 15,
    Color cor = AppColors.ink,
    FontWeight peso = FontWeight.w400,
    double altura = 1.45,
  }) => GoogleFonts.inter(
    fontSize: tamanho,
    fontWeight: peso,
    height: altura,
    color: cor,
  );

  /// Rótulo de campo de formulário (Inter 600, 13px, cor de apoio).
  static TextStyle campoRotulo() =>
      corpo(tamanho: 13, peso: FontWeight.w600, cor: AppColors.muted);
}
