import 'package:freezed_annotation/freezed_annotation.dart';

part 'resultado_pagamento.freezed.dart';
part 'resultado_pagamento.g.dart';

/// Situação final de uma tentativa de pagamento, no vocabulário da ponte.
enum StatusPagamento { aprovado, recusado, cancelado, erro }

/// Resultado de `pagar` exatamente como a página recebe (e como fica
/// guardado na lista de pendentes). O JSON deste objeto é contrato com o
/// servidor: não renomear campo sem mudar o `CLAUDE.md` e a página.
@freezed
abstract class ResultadoPagamento with _$ResultadoPagamento {
  const factory ResultadoPagamento({
    required StatusPagamento status,
    @Default('') String mensagem,
    required String idTransacao,
    required String forma,
    required int valorCentavos,
    String? nsuSitef,
    String? nsuHost,
    String? codigoAutorizacao,
    String? bandeira,
    String? rede,
    int? parcelas,
    String? viaCliente,

    /// Todos os extras devolvidos pelo SiTef, sem tratamento.
    @Default(<String, String>{}) Map<String, String> dadosBrutos,
  }) = _ResultadoPagamento;

  factory ResultadoPagamento.fromJson(Map<String, dynamic> json) =>
      _$ResultadoPagamentoFromJson(json);
}

/// Pedido de pagamento já validado (vindo da página ou do teste da
/// Manutenção).
@freezed
abstract class PedidoPagamento with _$PedidoPagamento {
  const factory PedidoPagamento({
    required String idTransacao,
    required int valorCentavos,

    /// `pix`, `debito` ou `credito`.
    required String forma,
    @Default(1) int parcelas,
    String? descricao,
  }) = _PedidoPagamento;
}
