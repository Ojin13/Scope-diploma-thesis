// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_arena_charges_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetArenaChargesResponseDto _$GetArenaChargesResponseDtoFromJson(
  Map<String, dynamic> json,
) => _GetArenaChargesResponseDto(
  charges: ArenaChargesDto.fromJson(json['charges'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetArenaChargesResponseDtoToJson(
  _GetArenaChargesResponseDto instance,
) => <String, dynamic>{'charges': instance.charges};
