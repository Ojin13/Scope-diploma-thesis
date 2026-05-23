// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_unit_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitUnitDto _$HabitUnitDtoFromJson(Map<String, dynamic> json) =>
    _HabitUnitDto(
      id: json['id'] as String,
      name: json['name'] as String,
      unitType: $enumDecode(_$UnitTypeEnumMap, json['unitType']),
      isGlobal: json['isGlobal'] as bool,
      isArchived: json['isArchived'] as bool,
      isTemplate: json['isTemplate'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
      isClonedFromPremade: json['isClonedFromPremade'] as bool? ?? false,
    );

Map<String, dynamic> _$HabitUnitDtoToJson(_HabitUnitDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'unitType': _$UnitTypeEnumMap[instance.unitType]!,
      'isGlobal': instance.isGlobal,
      'isArchived': instance.isArchived,
      'isTemplate': instance.isTemplate,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'isClonedFromPremade': instance.isClonedFromPremade,
    };

const _$UnitTypeEnumMap = {
  UnitType.weight: 'weight',
  UnitType.time: 'time',
  UnitType.length: 'length',
  UnitType.volume: 'volume',
  UnitType.custom: 'custom',
  UnitType.times: 'times',
};
