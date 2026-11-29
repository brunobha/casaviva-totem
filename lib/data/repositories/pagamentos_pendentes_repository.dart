import 'dart:convert';

import '../../core/storage/armazenamento_local.dart';
import '../models/resultado_pagamento.dart';

/// Pagamentos aprovados que a página ainda não confirmou ter registrado no
/// servidor. Gravados ANTES de responder à página: se a página ou o app
/// cair entre a aprovação e o registro, o pagamento não se perde.
class PagamentosPendentesRepository {
  PagamentosPendentesRepository(this._armazenamento);

  static const chave = 'pagamentos_pendentes';

  final ArmazenamentoLocal _armazenamento;

  /// Escritas em fila: um `remover` simultâneo a um `adicionar` não pode
  /// apagar um aprovado que acabou de entrar.
  Future<void> _fila = Future<void>.value();

  Future<T> _emFila<T>(Future<T> Function() tarefa) {
    final resultado = _fila.then((_) => tarefa());
    _fila = resultado.then((_) {}, onError: (_) {});
    return resultado;
  }

  Future<List<ResultadoPagamento>> listar() async {
    final texto = await _armazenamento.ler(chave);
    if (texto == null || texto.isEmpty) return [];
    try {
      final lista = jsonDecode(texto) as List<dynamic>;
      return [
        for (final item in lista)
          ResultadoPagamento.fromJson(item as Map<String, dynamic>),
      ];
    } catch (_) {
      // Nunca apaga o que não conseguiu ler: um pagamento pode estar ali.
      return [];
    }
  }

  /// Antes de gravar por cima de um conteúdo ilegível, guarda uma cópia dele
  /// (pode conter um aprovado) em vez de perdê-lo.
  Future<List<ResultadoPagamento>> _listarParaGravar() async {
    final texto = await _armazenamento.ler(chave);
    if (texto == null || texto.isEmpty) return [];
    try {
      final lista = jsonDecode(texto) as List<dynamic>;
      return [
        for (final item in lista)
          ResultadoPagamento.fromJson(item as Map<String, dynamic>),
      ];
    } catch (_) {
      await _armazenamento.gravar(
        '${chave}_ilegivel_${DateTime.now().millisecondsSinceEpoch}',
        texto,
      );
      return [];
    }
  }

  /// Procura um pendente pelo id da transação.
  Future<ResultadoPagamento?> buscar(String idTransacao) async {
    for (final p in await listar()) {
      if (p.idTransacao == idTransacao) return p;
    }
    return null;
  }

  /// Acrescenta (ou substitui, pelo mesmo id) um pagamento aprovado.
  Future<void> adicionar(ResultadoPagamento pagamento) => _emFila(() async {
    final lista = await _listarParaGravar()
      ..removeWhere((p) => p.idTransacao == pagamento.idTransacao)
      ..add(pagamento);
    await _gravar(lista);
  });

  /// Remove da lista; devolve se existia.
  Future<bool> remover(String idTransacao) => _emFila(() async {
    final lista = await _listarParaGravar();
    final antes = lista.length;
    lista.removeWhere((p) => p.idTransacao == idTransacao);
    if (lista.length == antes) return false;
    await _gravar(lista);
    return true;
  });

  Future<void> _gravar(List<ResultadoPagamento> lista) => _armazenamento.gravar(
    chave,
    jsonEncode([for (final p in lista) p.toJson()]),
  );
}
