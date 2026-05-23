// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'publish_habit_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PublishHabitRequestDto _$PublishHabitRequestDtoFromJson(
  Map<String, dynamic> json,
) => _PublishHabitRequestDto(
  habitName: json['habitName'] as String,
  description: json['description'] as String,
  isBadHabit: json['isBadHabit'] as bool,
  iconCode: json['iconCode'] as String,
  categoryType: $enumDecode(_$HabitCategoryTypeEnumMap, json['categoryType']),
  habitUnit: PublishHabitUnitDataDto.fromJson(
    json['habitUnit'] as Map<String, dynamic>,
  ),
  habitInterval: PublishHabitIntervalDataDto.fromJson(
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

Map<String, dynamic> _$PublishHabitRequestDtoToJson(
  _PublishHabitRequestDto instance,
) => <String, dynamic>{
  'habitName': instance.habitName,
  'description': instance.description,
  'isBadHabit': instance.isBadHabit,
  'iconCode': instance.iconCode,
  'categoryType': _$HabitCategoryTypeEnumMap[instance.categoryType]!,
  'habitUnit': instance.habitUnit,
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

_PublishHabitUnitDataDto _$PublishHabitUnitDataDtoFromJson(
  Map<String, dynamic> json,
) => _PublishHabitUnitDataDto(
  id: json['id'] as String,
  name: json['name'] as String,
  unitType: $enumDecode(_$UnitTypeEnumMap, json['unitType']),
  isGlobal: json['isGlobal'] as bool,
);

Map<String, dynamic> _$PublishHabitUnitDataDtoToJson(
  _PublishHabitUnitDataDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'unitType': _$UnitTypeEnumMap[instance.unitType]!,
  'isGlobal': instance.isGlobal,
};

const _$UnitTypeEnumMap = {
  UnitType.weight: 'weight',
  UnitType.time: 'time',
  UnitType.length: 'length',
  UnitType.volume: 'volume',
  UnitType.custom: 'custom',
  UnitType.times: 'times',
};

_PublishHabitIntervalDataDto _$PublishHabitIntervalDataDtoFromJson(
  Map<String, dynamic> json,
) => _PublishHabitIntervalDataDto(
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
  habitUnitId: json['habitUnitId'] as String,
  goalUnitId: json['goalUnitId'] as String,
);

Map<String, dynamic> _$PublishHabitIntervalDataDtoToJson(
  _PublishHabitIntervalDataDto instance,
) => <String, dynamic>{
  'goalIntervalType': _$GoalIntervalTypeEnumMap[instance.goalIntervalType]!,
  'showHabitIntervalType':
      _$ShowHabitIntervalTypeEnumMap[instance.showHabitIntervalType]!,
  'showHabitOnDays': instance.showHabitOnDays,
  'completionGoal': instance.completionGoal,
  'habitUnitId': instance.habitUnitId,
  'goalUnitId': instance.goalUnitId,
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
