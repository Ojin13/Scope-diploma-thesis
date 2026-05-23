// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_published_habit_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdatePublishedHabitRequestDto _$UpdatePublishedHabitRequestDtoFromJson(
  Map<String, dynamic> json,
) => _UpdatePublishedHabitRequestDto(
  premadeHabitId: json['premadeHabitId'] as String,
  habitName: json['habitName'] as String,
  description: json['description'] as String,
  isBadHabit: json['isBadHabit'] as bool,
  iconCode: json['iconCode'] as String,
  categoryType: $enumDecode(_$HabitCategoryTypeEnumMap, json['categoryType']),
  habitInterval: UpdatePublishedHabitIntervalDataDto.fromJson(
    json['habitInterval'] as Map<String, dynamic>,
  ),
  statStrength: (json['statStrength'] as num?)?.toInt(),
  statIntelligence: (json['statIntelligence'] as num?)?.toInt(),
  statSocial: (json['statSocial'] as num?)?.toInt(),
  statVitality: (json['statVitality'] as num?)?.toInt(),
  statClarity: (json['statClarity'] as num?)?.toInt(),
  statCharisma: (json['statCharisma'] as num?)?.toInt(),
  statWillpower: (json['statWillpower'] as num?)?.toInt(),
);

Map<String, dynamic> _$UpdatePublishedHabitRequestDtoToJson(
  _UpdatePublishedHabitRequestDto instance,
) => <String, dynamic>{
  'premadeHabitId': instance.premadeHabitId,
  'habitName': instance.habitName,
  'description': instance.description,
  'isBadHabit': instance.isBadHabit,
  'iconCode': instance.iconCode,
  'categoryType': _$HabitCategoryTypeEnumMap[instance.categoryType]!,
  'habitInterval': instance.habitInterval,
  'statStrength': instance.statStrength,
  'statIntelligence': instance.statIntelligence,
  'statSocial': instance.statSocial,
  'statVitality': instance.statVitality,
  'statClarity': instance.statClarity,
  'statCharisma': instance.statCharisma,
  'statWillpower': instance.statWillpower,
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

_UpdatePublishedHabitIntervalDataDto
_$UpdatePublishedHabitIntervalDataDtoFromJson(Map<String, dynamic> json) =>
    _UpdatePublishedHabitIntervalDataDto(
      goalIntervalType: $enumDecode(
        _$GoalIntervalTypeEnumMap,
        json['goalIntervalType'],
      ),
      showHabitIntervalType: $enumDecode(
        _$ShowHabitIntervalTypeEnumMap,
        json['showHabitIntervalType'],
      ),
      showHabitOnDays: json['showHabitOnDays'] as String,
      completionGoal: (json['completionGoal'] as num).toDouble(),
    );

Map<String, dynamic> _$UpdatePublishedHabitIntervalDataDtoToJson(
  _UpdatePublishedHabitIntervalDataDto instance,
) => <String, dynamic>{
  'goalIntervalType': _$GoalIntervalTypeEnumMap[instance.goalIntervalType]!,
  'showHabitIntervalType':
      _$ShowHabitIntervalTypeEnumMap[instance.showHabitIntervalType]!,
  'showHabitOnDays': instance.showHabitOnDays,
  'completionGoal': instance.completionGoal,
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
