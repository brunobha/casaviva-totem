import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Chave/valor persistente do aparelho. Interface mínima para os
/// repositórios serem testados com um mapa em memória.
abstract interface class ArmazenamentoLocal {
  Future<String?> ler(String chave);
  Future<void> gravar(String chave, String valor);
  Future<void> apagar(String chave);
}

/// Implementação sobre `flutter_secure_storage`: guarda PIN, CNPJs e os
/// pagamentos aprovados ainda não confirmados, tudo criptografado pelo SO.
class ArmazenamentoSeguro implements ArmazenamentoLocal {
  ArmazenamentoSeguro([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<String?> ler(String chave) => _storage.read(key: chave);

  @override
  Future<void> gravar(String chave, String valor) =>
      _storage.write(key: chave, value: valor);

  @override
  Future<void> apagar(String chave) => _storage.delete(key: chave);
}
