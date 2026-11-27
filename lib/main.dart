import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/nativo/totem_nativo.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final nativo = TotemNativoCanal();

  // Exigência Clover: erro inesperado sai do modo cliente e trava a tela.
  // Erro de desenho (overflow) é só cosmético e não trava o totem.
  FlutterError.onError = (detalhes) {
    FlutterError.presentError(detalhes);
    if (detalhes.library != 'rendering library') {
      _travar(nativo, detalhes.exceptionAsString());
    }
  };
  PlatformDispatcher.instance.onError = (erro, pilha) {
    debugPrint('Erro não tratado: $erro\n$pilha');
    _travar(nativo, '$erro');
    return true;
  };

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  runApp(const ProviderScope(child: TotemApp()));
}

void _travar(TotemNativo nativo, String motivo) {
  if (kDebugMode) debugPrint('Travando o totem: $motivo');
  nativo.travar(motivo).catchError((_) {});
}
