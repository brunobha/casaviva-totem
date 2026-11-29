import 'package:flutter/services.dart';

import '../../data/models/estado_aparelho.dart';

/// Tudo que a casca pede ao Android (plugin interno, MethodChannel
/// `casaviva/totem`, ver `android/.../TotemPlugin.kt`). Interface para os
/// testes trocarem por um fake; fora de um Clover o lado nativo vira no-op.
abstract interface class TotemNativo {
  Future<EstadoAparelho> estado();

  /// Destrava a tela (funcionário padrão ou [idFuncionario]) e liga o modo
  /// cliente. Devolve um texto curto do que aconteceu, para a Manutenção.
  Future<String> iniciarKiosk({String? idFuncionario});

  /// Liga/desliga o modo cliente; devolve o estado final.
  Future<bool> definirModoCliente(bool ativo);

  /// Inverte o modo cliente (5 toques no canto); devolve o estado final.
  Future<bool> alternarModoCliente();

  /// Chama o SiTef Sales App e devolve o retorno já normalizado pelo
  /// Kotlin (`cancelado`, `codResp`, `nsuSitef`... e `dadosBrutos`).
  Future<Map<String, Object?>> pagarSitef(Map<String, Object?> parametros);

  /// Retorno do SiTef que chegou sem ninguém esperando (o Android recriou a
  /// tela no meio do pagamento): `{pedido, retorno}` ou null. Já apaga.
  Future<Map<String, Object?>?> retornoOrfao();

  /// Desenha o cupom como imagem e manda para a impressora Clover.
  Future<void> imprimir(Map<String, Object?> cupom);

  Future<void> som(String tipo);

  /// Erro fatal: sai do modo cliente e trava a tela (exigência Clover).
  Future<void> travar(String motivo);

  /// Sai do app desligando o modo cliente.
  Future<void> sair();
}

/// Implementação real sobre o MethodChannel `casaviva/totem`.
class TotemNativoCanal implements TotemNativo {
  TotemNativoCanal([MethodChannel? canal])
    : _canal = canal ?? const MethodChannel('casaviva/totem');

  final MethodChannel _canal;

  @override
  Future<EstadoAparelho> estado() async {
    final mapa = await _canal.invokeMapMethod<Object?, Object?>('estado');
    return EstadoAparelho.doMapa(mapa ?? const {});
  }

  @override
  Future<String> iniciarKiosk({String? idFuncionario}) async {
    final r = await _canal.invokeMethod<String>('iniciarKiosk', {
      'idFuncionario': idFuncionario,
    });
    return r ?? '';
  }

  @override
  Future<bool> definirModoCliente(bool ativo) async =>
      await _canal.invokeMethod<bool>('definirModoCliente', {'ativo': ativo}) ??
      false;

  @override
  Future<bool> alternarModoCliente() async =>
      await _canal.invokeMethod<bool>('alternarModoCliente') ?? false;

  @override
  Future<Map<String, Object?>> pagarSitef(
    Map<String, Object?> parametros,
  ) async {
    final r = await _canal.invokeMapMethod<String, Object?>(
      'pagar',
      parametros,
    );
    return r ?? const {};
  }

  @override
  Future<Map<String, Object?>?> retornoOrfao() =>
      _canal.invokeMapMethod<String, Object?>('retornoOrfao');

  @override
  Future<void> imprimir(Map<String, Object?> cupom) =>
      _canal.invokeMethod<void>('imprimir', cupom);

  @override
  Future<void> som(String tipo) =>
      _canal.invokeMethod<void>('som', {'tipo': tipo});

  @override
  Future<void> travar(String motivo) =>
      _canal.invokeMethod<void>('travar', {'motivo': motivo});

  @override
  Future<void> sair() => _canal.invokeMethod<void>('sair');
}
