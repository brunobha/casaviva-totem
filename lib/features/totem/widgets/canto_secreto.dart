import 'package:flutter/material.dart';

/// Área invisível no canto superior direito: [toquesNecessarios] toques
/// dentro de [janela] chamam [onAtivado] (saída do modo cliente exigida pela
/// Clover e entrada da Manutenção). Bloqueia os toques da página só neste
/// quadrado.
class CantoSecreto extends StatefulWidget {
  const CantoSecreto({
    super.key,
    required this.onAtivado,
    this.tamanho = 72,
    this.toquesNecessarios = 5,
    this.janela = const Duration(seconds: 3),
  });

  final VoidCallback onAtivado;
  final double tamanho;
  final int toquesNecessarios;
  final Duration janela;

  @override
  State<CantoSecreto> createState() => _CantoSecretoState();
}

class _CantoSecretoState extends State<CantoSecreto> {
  final _toques = <DateTime>[];

  void _toque() {
    final agora = DateTime.now();
    _toques
      ..add(agora)
      ..removeWhere((t) => agora.difference(t) > widget.janela);
    if (_toques.length >= widget.toquesNecessarios) {
      _toques.clear();
      widget.onAtivado();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _toque,
      child: SizedBox.square(dimension: widget.tamanho),
    );
  }
}
