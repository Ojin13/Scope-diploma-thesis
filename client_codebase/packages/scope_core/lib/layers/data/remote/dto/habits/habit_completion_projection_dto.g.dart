// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_completion_projection_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitCompletionProjectionDto _$HabitCompletionProjectionDtoFromJson(
  Map<String, dynamic> json,
) => _HabitCompletionProjectionDto(
  id: json['id'] as String,
  premadeHabitId: json['premadeHabitId'] as String,
  projectionValue: (json['projectionValue'] as num).toInt(),
  projectionDescription: json['projectionDescription'] as String,
  timePeriod: $enumDecode(_$ProjectionTimePeriodEnumMap, json['timePeriod']),
  variant: $enumDecode(_$ProjectionVariantEnumMap, json['variant']),
  unitId: json['unitId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
);

Map<String, dynamic> _$HabitCompletionProjectionDtoToJson(
  _HabitCompletionProjectionDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'premadeHabitId': instance.premadeHabitId,
  'projectionValue': instance.projectionValue,
  'projectionDescription': instance.projectionDescription,
  'timePeriod': _$ProjectionTimePeriodEnumMap[instance.timePeriod]!,
  'variant': _$ProjectionVariantEnumMap[instance.variant]!,
  'unitId': instance.unitId,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
};

const _$ProjectionTimePeriodEnumMap = {
  ProjectionTimePeriod.month: 'month',
  ProjectionTimePeriod.sixMonths: 'sixMonths',
  ProjectionTimePeriod.year: 'year',
  ProjectionTimePeriod.fiveYears: 'fiveYears',
  ProjectionTimePeriod.tenYears: 'tenYears',
};

const _$ProjectionVariantEnumMap = {
  ProjectionVariant.weak: 'weak',
  ProjectionVariant.ideal: 'ideal',
  ProjectionVariant.overkill: 'overkill',
};
