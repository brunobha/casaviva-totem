import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// Pede o PIN de manutenção; devolve `true` se conferiu. Três erros fecham
/// o diálogo (o técnico repete os 5 toques).
Future<bool> pedirPin(BuildContext context, String pinCorreto) async {
  final resultado = await showDialog<bool>(
    context: context,
    barrierDismissible: true,
    builder: (_) => _PinDialog(pinCorreto: pinCorreto),
  );
  return resultado ?? false;
}

class _PinDialog extends StatefulWidget {
  const _PinDialog({required this.pinCorreto});

  final String pinCorreto;

  @override
  State<_PinDialog> createState() => _PinDialogState();
}

class _PinDialogState extends State<_PinDialog> {
  final _pin = TextEditingController();
  int _erros = 0;
  String? _mensagem;

  @override
  void dispose() {
    _pin.dispose();
    super.dispose();
  }

  void _conferir() {
    if (_pin.text == widget.pinCorreto) {
      Navigator.of(context).pop(true);
      return;
    }
    _erros++;
    if (_erros >= 3) {
      Navigator.of(context).pop(false);
      return;
    }
    setState(() {
      _mensagem = 'PIN incorreto.';
      _pin.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.cream,
      title: Text('Manutenção', style: AppTextStyles.cardTitulo(tamanho: 24)),
      content: TextField(
        controller: _pin,
        autofocus: true,
        obscureText: true,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        maxLength: 8,
        onSubmitted: (_) => _conferir(),
        decoration: InputDecoration(
          hintText: 'PIN de manutenção',
          errorText: _mensagem,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text('Cancelar', style: AppTextStyles.botao()),
        ),
        TextButton(
          onPressed: _conferir,
          child: Text('Entrar', style: AppTextStyles.botao()),
        ),
      ],
    );
  }
}
