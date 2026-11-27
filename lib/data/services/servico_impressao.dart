import 'package:flutter/foundation.dart';

import '../../core/nativo/totem_nativo.dart';

/// Tipos de item aceitos no cupom da ação `imprimir`.
const tiposItemCupom = {
  'texto',
  'colunas',
  'linha',
  'espaco',
  'qrcode',
  'corte',
};

/// Imprime o cupom montado pela página: na impressora Clover (desenhado
/// como imagem no Kotlin) ou, em modo simulado, só no log.
class ServicoImpressao {
  ServicoImpressao(this._nativo);

  final TotemNativo _nativo;

  /// Confere o formato do cupom; devolve a mensagem de erro ou nulo.
  static String? validar(Map<String, Object?> cupom) {
    final itens = cupom['itens'];
    if (itens is! List || itens.isEmpty) {
      return 'O cupom precisa de uma lista "itens" não vazia.';
    }
    for (var i = 0; i < itens.length; i++) {
      final item = itens[i];
      if (item is! Map || !tiposItemCupom.contains(item['tipo'])) {
        return 'Item $i do cupom com tipo inválido.';
      }
    }
    final largura = cupom['largura'];
    if (largura != null && (largura is! int || largura < 16)) {
      return 'Largura do cupom inválida.';
    }
    return null;
  }

  Future<void> imprimir(
    Map<String, Object?> cupom, {
    required bool simulado,
  }) async {
    if (simulado) {
      debugPrint('IMPRESSAO SIMULADA\n${textoDoCupom(cupom)}');
      return;
    }
    await _nativo.imprimir({'largura': cupom['largura'] ?? 48, ...cupom});
  }

  /// Versão em texto puro do cupom (log do modo simulado).
  static String textoDoCupom(Map<String, Object?> cupom) {
    final largura = (cupom['largura'] as int?) ?? 48;
    final linhas = <String>[];
    for (final item in (cupom['itens'] as List? ?? const [])) {
      if (item is! Map) continue;
      switch (item['tipo']) {
        case 'texto':
          final texto = '${item['texto'] ?? ''}';
          linhas.add(switch (item['alinhamento']) {
            'centro' => _centro(texto, largura),
            'direita' => texto.padLeft(largura),
            _ => texto,
          });
        case 'colunas':
          final esq = '${item['esquerda'] ?? ''}';
          final dir = '${item['direita'] ?? ''}';
          final espaco = largura - esq.length - dir.length;
          linhas.add('$esq${' ' * (espaco < 1 ? 1 : espaco)}$dir');
        case 'linha':
          linhas.add('-' * largura);
        case 'espaco':
          final n = (item['linhas'] as int?) ?? 1;
          linhas.addAll(List.filled(n, ''));
        case 'qrcode':
          linhas.add(_centro('[QR ${item['valor'] ?? ''}]', largura));
        case 'corte':
          linhas.add('=' * largura);
      }
    }
    return linhas.join('\n');
  }

  static String _centro(String texto, int largura) {
    final sobra = largura - texto.length;
    return sobra <= 0 ? texto : '${' ' * (sobra ~/ 2)}$texto';
  }
}
