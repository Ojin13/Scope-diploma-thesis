// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_arena_entry_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PurchaseArenaEntryResponseDto _$PurchaseArenaEntryResponseDtoFromJson(
  Map<String, dynamic> json,
) => _PurchaseArenaEntryResponseDto(
  goldAmount: (json['goldAmount'] as num).toInt(),
  silverAmount: (json['silverAmount'] as num).toInt(),
  charges: ArenaChargesDto.fromJson(json['charges'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PurchaseArenaEntryResponseDtoToJson(
  _PurchaseArenaEntryResponseDto instance,
) => <String, dynamic>{
  'goldAmount': instance.goldAmount,
  'silverAmount': instance.silverAmount,
  'charges': instance.charges,
};
