// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_premade_habit_by_id_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetPremadeHabitByIdResponseDto _$GetPremadeHabitByIdResponseDtoFromJson(
  Map<String, dynamic> json,
) => _GetPremadeHabitByIdResponseDto(
  premadeHabit: PremadeHabitDto.fromJson(
    json['premadeHabit'] as Map<String, dynamic>,
  ),
  unit: HabitUnitDto.fromJson(json['unit'] as Map<String, dynamic>),
  interval: HabitIntervalDto.fromJson(json['interval'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetPremadeHabitByIdResponseDtoToJson(
  _GetPremadeHabitByIdResponseDto instance,
) => <String, dynamic>{
  'premadeHabit': instance.premadeHabit,
  'unit': instance.unit,
  'interval': instance.interval,
};
