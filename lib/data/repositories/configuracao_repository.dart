import 'dart:convert';

import '../../core/storage/armazenamento_local.dart';
import '../models/totem_config.dart';

/// Lê e grava a [TotemConfig] do aparelho (uma chave só, JSON).
class ConfiguracaoRepository {
  ConfiguracaoRepository(this._armazenamento);

  static const chave = 'totem_config';

  final ArmazenamentoLocal _armazenamento;

  /// Configuração salva, ou nulo se o totem ainda não foi configurado. JSON
  /// corrompido conta como "não configurado" (cai na tela de Configuração
  /// em vez de travar o boot).
  Future<TotemConfig?> carregar() async {
    final texto = await _armazenamento.ler(chave);
    if (texto == null || texto.isEmpty) return null;
    try {
      return TotemConfig.fromJson(jsonDecode(texto) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> salvar(TotemConfig config) =>
      _armazenamento.gravar(chave, jsonEncode(config.toJson()));
}
