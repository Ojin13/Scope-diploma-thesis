// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_completion_log_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitCompletionLogDto _$HabitCompletionLogDtoFromJson(
  Map<String, dynamic> json,
) => _HabitCompletionLogDto(
  id: json['id'] as String,
  habitId: json['habitId'] as String,
  unitId: json['unitId'] as String,
  intervalId: json['intervalId'] as String,
  logValue: (json['logValue'] as num).toDouble(),
  gainedExperience: (json['gainedExperience'] as num).toInt(),
  logPrice: (json['logPrice'] as num).toInt(),
  logTime: DateTime.parse(json['logTime'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
  wonTimerBattle: json['wonTimerBattle'] as bool? ?? false,
  gainedStrength: (json['gainedStrength'] as num?)?.toInt(),
  gainedIntelligence: (json['gainedIntelligence'] as num?)?.toInt(),
  gainedSocial: (json['gainedSocial'] as num?)?.toInt(),
  gainedVitality: (json['gainedVitality'] as num?)?.toInt(),
  gainedClarity: (json['gainedClarity'] as num?)?.toInt(),
  gainedCharisma: (json['gainedCharisma'] as num?)?.toInt(),
  gainedWillpower: (json['gainedWillpower'] as num?)?.toInt(),
  logNote: json['logNote'] as String?,
);

Map<String, dynamic> _$HabitCompletionLogDtoToJson(
  _HabitCompletionLogDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'habitId': instance.habitId,
  'unitId': instance.unitId,
  'intervalId': instance.intervalId,
  'logValue': instance.logValue,
  'gainedExperience': instance.gainedExperience,
  'logPrice': instance.logPrice,
  'logTime': instance.logTime.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
  'wonTimerBattle': instance.wonTimerBattle,
  'gainedStrength': instance.gainedStrength,
  'gainedIntelligence': instance.gainedIntelligence,
  'gainedSocial': instance.gainedSocial,
  'gainedVitality': instance.gainedVitality,
  'gainedClarity': instance.gainedClarity,
  'gainedCharisma': instance.gainedCharisma,
  'gainedWillpower': instance.gainedWillpower,
  'logNote': instance.logNote,
};
