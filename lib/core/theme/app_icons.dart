import 'package:flutter/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Mapa central de ícones da casca do totem (Material Symbols "Rounded",
/// mesmo critério do app de membros): nenhuma `View` escolhe um `Symbols.*`
/// avulso, sempre reusa ou acrescenta uma chave aqui.
class AppIcons {
  AppIcons._();

  /// Seta diagonal do círculo escuro do botão primário.
  static const IconData seta = Symbols.north_east_rounded;
  static const IconData voltar = Symbols.arrow_back_rounded;
  static const IconData atualizar = Symbols.refresh_rounded;
  static const IconData sair = Symbols.logout_rounded;
  static const IconData imprimir = Symbols.print_rounded;
  static const IconData pagar = Symbols.credit_card_rounded;
  static const IconData configurar = Symbols.settings_rounded;
  static const IconData modoCliente = Symbols.fullscreen_rounded;
  static const IconData semConexao = Symbols.wifi_off_rounded;
  static const IconData senha = Symbols.lock_rounded;
}
