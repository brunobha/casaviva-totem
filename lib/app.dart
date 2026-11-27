import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'features/configuracao/viewmodels/configuracao_atual.dart';
import 'features/configuracao/views/configuracao_view.dart';
import 'features/totem/views/totem_view.dart';

/// Raiz da casca: tema da marca, pt-BR e a escolha entre Configuração
/// inicial (aparelho sem configuração) e Totem. Sem go_router: são três
/// telas, e a Manutenção é empilhada com `Navigator.push`.
class TotemApp extends ConsumerWidget {
  const TotemApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(configuracaoAtualProvider);
    return MaterialApp(
      title: 'Casa Viva Totem',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      locale: const Locale('pt', 'BR'),
      supportedLocales: const [Locale('pt', 'BR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: PopScope(
        // O botão voltar do Android nunca fecha o totem.
        canPop: false,
        child: switch (config) {
          AsyncData(value: != null) => const TotemView(),
          AsyncData() || AsyncError() => const ConfiguracaoView(),
          _ => const ColoredBox(color: AppColors.ink),
        },
      ),
    );
  }
}
