import 'package:flutter/material.dart';

/// Logo oficial da Casa Viva ("Casa Viva Church" na caixa), o mesmo arquivo
/// do painel web (`../casaviva/public/images`), recortado e reduzido para o
/// app. Duas versões: preta (fundo claro) e branca ([sobreEscuro], login e
/// splash).
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.sobreEscuro = false, this.altura = 38});

  final bool sobreEscuro;
  final double altura;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      sobreEscuro
          ? 'assets/images/logo-casaviva-branca.png'
          : 'assets/images/logo-casaviva-preta.png',
      height: altura,
      fit: BoxFit.contain,
      semanticLabel: 'Casa Viva',
    );
  }
}
