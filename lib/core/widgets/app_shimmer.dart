import 'package:flutter/material.dart';

/// Efeito de "tarja" deslizando na horizontal sobre um bloco placeholder -
/// usar envolvendo um `Container` com cor/tamanho de placeholder, em telas
/// com dado ainda carregando, no lugar de `CircularProgressIndicator`.
class AppShimmer extends StatefulWidget {
  const AppShimmer({super.key, required this.child});

  final Widget child;

  @override
  State<AppShimmer> createState() => _AppShimmerState();
}

class _AppShimmerState extends State<AppShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        final dx = 1.5 - 2.0 * t;
        final border = Theme.of(context).colorScheme.outline;
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment(-1 + dx, 0),
              end: Alignment(1 + dx, 0),
              colors: [
                border,
                Theme.of(context).colorScheme.onSurfaceVariant
                    .withValues(alpha: 0.18),
                border,
              ],
              stops: const [0.0, 0.5, 1.0],
            ).createShader(bounds);
          },
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// Tarja branca translúcida deslizando por cima do fundo do botão, usada
/// enquanto um `AppButton` está em `loading`, no lugar de girar um spinner -
/// ver [AppButtonLoading].
class AppButtonShimmerOverlay extends StatefulWidget {
  const AppButtonShimmerOverlay({super.key});

  @override
  State<AppButtonShimmerOverlay> createState() =>
      _AppButtonShimmerOverlayState();
}

class _AppButtonShimmerOverlayState extends State<AppButtonShimmerOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        final dx = 1.5 - 2.0 * t;
        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(-1 + dx, 0),
              end: Alignment(1 + dx, 0),
              colors: const [
                Colors.transparent,
                Color(0x59FFFFFF),
                Colors.transparent,
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
        );
      },
    );
  }
}

/// Envolve o conteúdo de um botão de submit: enquanto [loading], esconde o
/// [child] (mantendo o espaço ocupado) e mostra só a tarja de
/// [AppButtonShimmerOverlay] por cima do fundo do botão - nunca um spinner.
class AppButtonLoading extends StatelessWidget {
  const AppButtonLoading({
    super.key,
    required this.loading,
    required this.child,
    this.padding = EdgeInsets.zero,
  });

  final bool loading;
  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Padding(
          padding: padding,
          child: Visibility(
            visible: !loading,
            maintainState: true,
            maintainAnimation: true,
            maintainSize: true,
            child: child,
          ),
        ),
        if (loading) const Positioned.fill(child: AppButtonShimmerOverlay()),
      ],
    );
  }
}

/// Placeholder retangular pronto (bloco cinza com cantos arredondados) já
/// dentro de um [AppShimmer] - pra linha de texto/campo/avatar em loading.
class AppShimmerBox extends StatelessWidget {
  const AppShimmerBox({
    super.key,
    this.width,
    this.height = 14,
    this.borderRadius = 6,
  });

  final double? width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}
