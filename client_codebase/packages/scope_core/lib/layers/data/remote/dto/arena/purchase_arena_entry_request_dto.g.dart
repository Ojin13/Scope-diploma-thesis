// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_arena_entry_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PurchaseArenaEntryRequestDto _$PurchaseArenaEntryRequestDtoFromJson(
  Map<String, dynamic> json,
) => _PurchaseArenaEntryRequestDto(
  idempotencyKey: json['idempotencyKey'] as String,
  cost: (json['cost'] as num).toInt(),
);

Map<String, dynamic> _$PurchaseArenaEntryRequestDtoToJson(
  _PurchaseArenaEntryRequestDto instance,
) => <String, dynamic>{
  'idempotencyKey': instance.idempotencyKey,
  'cost': instance.cost,
};
