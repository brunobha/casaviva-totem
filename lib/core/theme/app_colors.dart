import 'package:flutter/material.dart';

/// Paleta do app de membros da Casa Viva, copiada 1:1 dos tokens do pacote de
/// design (`design-tokens.css`, identidade visual do site da igreja). Nenhuma
/// tela deve referenciar uma cor fora desta classe - qualquer ajuste de marca
/// acontece aqui, uma vez só.
///
/// O app é só tema claro (fundo [page]); o "escuro" do design é usado em
/// blocos pontuais (cards escuros, tab bar, login), não como tema alternativo.
class AppColors {
  AppColors._();

  /// Preto quente: texto principal, cards escuros, tab bar, bordas de campo.
  static const Color ink = Color(0xFF0C0B0A);

  /// Creme: cards sobre o fundo e texto sobre fundo escuro.
  static const Color cream = Color(0xFFF7F4EF);

  /// Fundo das telas claras.
  static const Color page = Color(0xFFECE6DD);

  /// Divisores finos sobre cards claros.
  static const Color line = Color(0xFFE3DCD0);

  /// Cor-marca: botão primário, item ativo da tab bar, destaques sobre escuro.
  static const Color amber = Color(0xFFE09900);

  /// Âmbar para texto grande (>= 24px) sobre fundo claro - o [amber] puro não
  /// tem contraste suficiente sobre creme/page.
  static const Color amberTextLarge = Color(0xFFA56A00);

  /// Âmbar para texto pequeno (rótulos) sobre cards claros.
  static const Color amberText = Color(0xFF8A5800);

  /// Texto de apoio sobre fundo claro.
  static const Color muted = Color(0xFF6B645B);

  /// Texto de apoio sobre fundo escuro (e ícones inativos da tab bar).
  static const Color mutedDark = Color(0xFFA9A39A);

  /// Texto corrido sobre fundo escuro.
  static const Color onDarkSoft = Color(0xFFD9D3C9);

  /// Fundo do avatar de iniciais dentro de um card escuro (um tom acima do
  /// [ink], como no protótipo do Perfil).
  static const Color inkSoft = Color(0xFF171513);

  /// Erro (borda/texto de campo inválido, toast e alerta de erro). O pacote
  /// de design não define vermelho - tom escolhido pra ter contraste AA sobre
  /// [cream] e [page] sem brigar com o âmbar da marca.
  static const Color erro = Color(0xFFB3261E);

  /// Sucesso (alerta de sucesso). Mesmo critério de [erro]: fora dos tokens,
  /// escolhido por contraste sobre [cream].
  static const Color sucesso = Color(0xFF2E6B3A);
}
