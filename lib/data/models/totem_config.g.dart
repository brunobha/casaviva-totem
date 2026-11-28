// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totem_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TotemConfig _$TotemConfigFromJson(Map<String, dynamic> json) => _TotemConfig(
  url: json['url'] as String,
  pin: json['pin'] as String,
  empresaSitef: json['empresaSitef'] as String? ?? '',
  enderecoSitef: json['enderecoSitef'] as String? ?? '',
  cnpjEstabelecimento: json['cnpjEstabelecimento'] as String? ?? '',
  cnpjAutomacao: json['cnpjAutomacao'] as String? ?? '',
  operador: json['operador'] as String? ?? '0001',
  idFuncionarioClover: json['idFuncionarioClover'] as String? ?? '',
  simular: json['simular'] as bool? ?? false,
  marca: json['marca'] as String? ?? 'casaviva',
);

Map<String, dynamic> _$TotemConfigToJson(_TotemConfig instance) =>
    <String, dynamic>{
      'url': instance.url,
      'pin': instance.pin,
      'empresaSitef': instance.empresaSitef,
      'enderecoSitef': instance.enderecoSitef,
      'cnpjEstabelecimento': instance.cnpjEstabelecimento,
      'cnpjAutomacao': instance.cnpjAutomacao,
      'operador': instance.operador,
      'idFuncionarioClover': instance.idFuncionarioClover,
      'simular': instance.simular,
      'marca': instance.marca,
    };
