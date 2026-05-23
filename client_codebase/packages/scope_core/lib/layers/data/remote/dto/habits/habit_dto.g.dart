// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitDto _$HabitDtoFromJson(Map<String, dynamic> json) => _HabitDto(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  isBadHabit: json['isBadHabit'] as bool,
  unitId: json['unitId'] as String,
  categoryType: $enumDecode(_$HabitCategoryTypeEnumMap, json['categoryType']),
  iconCode: json['iconCode'] as String,
  startDate: DateTime.parse(json['startDate'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
  isPublished: json['isPublished'] as bool,
  premadeHabitId: json['premadeHabitId'] as String?,
  endDate: json['endDate'] == null
      ? null
      : DateTime.parse(json['endDate'] as String),
  statStrength: (json['statStrength'] as num?)?.toInt(),
  statIntelligence: (json['statIntelligence'] as num?)?.toInt(),
  statSocial: (json['statSocial'] as num?)?.toInt(),
  statVitality: (json['statVitality'] as num?)?.toInt(),
  statClarity: (json['statClarity'] as num?)?.toInt(),
  statCharisma: (json['statCharisma'] as num?)?.toInt(),
  statWillpower: (json['statWillpower'] as num?)?.toInt(),
  reminderMinuteOfDay: (json['reminderMinuteOfDay'] as num?)?.toInt(),
);

Map<String, dynamic> _$HabitDtoToJson(_HabitDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'isBadHabit': instance.isBadHabit,
  'unitId': instance.unitId,
  'categoryType': _$HabitCategoryTypeEnumMap[instance.categoryType]!,
  'iconCode': instance.iconCode,
  'startDate': instance.startDate.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
  'isPublished': instance.isPublished,
  'premadeHabitId': instance.premadeHabitId,
  'endDate': instance.endDate?.toIso8601String(),
  'statStrength': instance.statStrength,
  'statIntelligence': instance.statIntelligence,
  'statSocial': instance.statSocial,
  'statVitality': instance.statVitality,
  'statClarity': instance.statClarity,
  'statCharisma': instance.statCharisma,
  'statWillpower': instance.statWillpower,
  'reminderMinuteOfDay': instance.reminderMinuteOfDay,
};

const _$HabitCategoryTypeEnumMap = {
  HabitCategoryType.fitness: 'fitness',
  HabitCategoryType.social: 'social',
  HabitCategoryType.mindfulness: 'mindfulness',
  HabitCategoryType.learning: 'learning',
  HabitCategoryType.finance: 'finance',
  HabitCategoryType.work: 'work',
  HabitCategoryType.nutrition: 'nutrition',
  HabitCategoryType.health: 'health',
  HabitCategoryType.other: 'other',
  HabitCategoryType.wrath: 'wrath',
  HabitCategoryType.pride: 'pride',
  HabitCategoryType.sloth: 'sloth',
  HabitCategoryType.lust: 'lust',
  HabitCategoryType.gluttony: 'gluttony',
  HabitCategoryType.envy: 'envy',
  HabitCategoryType.greed: 'greed',
  HabitCategoryType.otherDemon: 'otherDemon',
};
