/// Medidas compartilhadas do design (raios, margens, alvo de toque), copiadas
/// dos tokens do pacote de design (`--cv-radius-*`, `--cv-gutter`,
/// `--cv-touch`) - nenhuma tela deve repetir esses números soltos.
class AppDimens {
  AppDimens._();

  /// Margem lateral das telas.
  static const double gutter = 20;

  /// Espaço vertical padrão entre blocos de uma tela.
  static const double gap = 20;

  /// Alvo de toque mínimo (acessibilidade) - todo botão/chip/link tem pelo
  /// menos esta altura.
  static const double touch = 44;

  /// Raio de card de lista.
  static const double radiusCard = 24;

  /// Raio de card grande / bloco escuro.
  static const double radiusCardLg = 28;

  /// Raio de campo de formulário.
  static const double radiusInput = 16;

  /// "Pílula": botões, chips, busca e tab bar.
  static const double radiusPill = 999;

  /// Altura de campo de formulário.
  static const double inputHeight = 52;

  /// Padding inferior do conteúdo rolável das abas, pra o último item não
  /// ficar escondido atrás da tab bar flutuante (mesmo valor do protótipo).
  static const double espacoTabBar = 120;
}
