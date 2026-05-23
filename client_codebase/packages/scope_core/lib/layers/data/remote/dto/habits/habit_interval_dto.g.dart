// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_interval_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitIntervalDto _$HabitIntervalDtoFromJson(Map<String, dynamic> json) =>
    _HabitIntervalDto(
      id: json['id'] as String,
      goalIntervalType: $enumDecode(
        _$GoalIntervalTypeEnumMap,
        json['goalIntervalType'],
      ),
      showHabitIntervalType: $enumDecode(
        _$ShowHabitIntervalTypeEnumMap,
        json['showHabitIntervalType'],
      ),
      showHabitOnDays: json['showHabitOnDays'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      completionGoal: (json['completionGoal'] as num).toDouble(),
      isGlobal: json['isGlobal'] as bool,
      habitUnitId: json['habitUnitId'] as String,
      goalUnitId: json['goalUnitId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
      habitId: json['habitId'] as String?,
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      isTemplate: json['isTemplate'] as bool? ?? false,
    );

Map<String, dynamic> _$HabitIntervalDtoToJson(_HabitIntervalDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'goalIntervalType': _$GoalIntervalTypeEnumMap[instance.goalIntervalType]!,
      'showHabitIntervalType':
          _$ShowHabitIntervalTypeEnumMap[instance.showHabitIntervalType]!,
      'showHabitOnDays': instance.showHabitOnDays,
      'startDate': instance.startDate.toIso8601String(),
      'completionGoal': instance.completionGoal,
      'isGlobal': instance.isGlobal,
      'habitUnitId': instance.habitUnitId,
      'goalUnitId': instance.goalUnitId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'habitId': instance.habitId,
      'endDate': instance.endDate?.toIso8601String(),
      'isTemplate': instance.isTemplate,
    };

const _$GoalIntervalTypeEnumMap = {
  GoalIntervalType.perDay: 'perDay',
  GoalIntervalType.perWeek: 'perWeek',
  GoalIntervalType.perMonth: 'perMonth',
};

const _$ShowHabitIntervalTypeEnumMap = {
  ShowHabitIntervalType.daily: 'daily',
  ShowHabitIntervalType.monthly: 'monthly',
};
