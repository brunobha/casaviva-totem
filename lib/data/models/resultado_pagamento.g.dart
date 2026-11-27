// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resultado_pagamento.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ResultadoPagamento _$ResultadoPagamentoFromJson(Map<String, dynamic> json) =>
    _ResultadoPagamento(
      status: $enumDecode(_$StatusPagamentoEnumMap, json['status']),
      mensagem: json['mensagem'] as String? ?? '',
      idTransacao: json['idTransacao'] as String,
      forma: json['forma'] as String,
      valorCentavos: (json['valorCentavos'] as num).toInt(),
      nsuSitef: json['nsuSitef'] as String?,
      nsuHost: json['nsuHost'] as String?,
      codigoAutorizacao: json['codigoAutorizacao'] as String?,
      bandeira: json['bandeira'] as String?,
      rede: json['rede'] as String?,
      parcelas: (json['parcelas'] as num?)?.toInt(),
      viaCliente: json['viaCliente'] as String?,
      dadosBrutos:
          (json['dadosBrutos'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const <String, String>{},
    );

Map<String, dynamic> _$ResultadoPagamentoToJson(_ResultadoPagamento instance) =>
    <String, dynamic>{
      'status': _$StatusPagamentoEnumMap[instance.status]!,
      'mensagem': instance.mensagem,
      'idTransacao': instance.idTransacao,
      'forma': instance.forma,
      'valorCentavos': instance.valorCentavos,
      'nsuSitef': instance.nsuSitef,
      'nsuHost': instance.nsuHost,
      'codigoAutorizacao': instance.codigoAutorizacao,
      'bandeira': instance.bandeira,
      'rede': instance.rede,
      'parcelas': instance.parcelas,
      'viaCliente': instance.viaCliente,
      'dadosBrutos': instance.dadosBrutos,
    };

const _$StatusPagamentoEnumMap = {
  StatusPagamento.aprovado: 'aprovado',
  StatusPagamento.recusado: 'recusado',
  StatusPagamento.cancelado: 'cancelado',
  StatusPagamento.erro: 'erro',
};
