// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_dungeon_required_habit_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PremadeDungeonRequiredHabitDto _$PremadeDungeonRequiredHabitDtoFromJson(
  Map<String, dynamic> json,
) => _PremadeDungeonRequiredHabitDto(
  id: json['id'] as String,
  premadeDungeonId: json['premadeDungeonId'] as String,
  premadeHabitId: json['premadeHabitId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
);

Map<String, dynamic> _$PremadeDungeonRequiredHabitDtoToJson(
  _PremadeDungeonRequiredHabitDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'premadeDungeonId': instance.premadeDungeonId,
  'premadeHabitId': instance.premadeHabitId,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
};
