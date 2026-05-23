// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_custom_premade_habits_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetAllCustomPremadeHabitsResponseDto
_$GetAllCustomPremadeHabitsResponseDtoFromJson(Map<String, dynamic> json) =>
    _GetAllCustomPremadeHabitsResponseDto(
      habits: (json['habits'] as List<dynamic>)
          .map((e) => CustomPremadeHabitDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetAllCustomPremadeHabitsResponseDtoToJson(
  _GetAllCustomPremadeHabitsResponseDto instance,
) => <String, dynamic>{'habits': instance.habits};

_CustomPremadeHabitDto _$CustomPremadeHabitDtoFromJson(
  Map<String, dynamic> json,
) => _CustomPremadeHabitDto(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  isBadHabit: json['isBadHabit'] as bool,
  acceptedUnitType: $enumDecode(_$UnitTypeEnumMap, json['acceptedUnitType']),
  unitId: json['unitId'] as String,
  intervalId: json['intervalId'] as String,
  categoryType: $enumDecode(_$HabitCategoryTypeEnumMap, json['categoryType']),
  iconCode: json['iconCode'] as String,
  numberOfUsers: (json['numberOfUsers'] as num).toInt(),
  authorId: json['authorId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
  unit: CustomPremadeHabitUnitDto.fromJson(
    json['unit'] as Map<String, dynamic>,
  ),
  interval: CustomPremadeHabitIntervalDto.fromJson(
    json['interval'] as Map<String, dynamic>,
  ),
  customBannerImageFilename: json['customBannerImageFilename'] as String?,
  statStrength: (json['statStrength'] as num?)?.toInt(),
  statIntelligence: (json['statIntelligence'] as num?)?.toInt(),
  statSocial: (json['statSocial'] as num?)?.toInt(),
  statVitality: (json['statVitality'] as num?)?.toInt(),
  statClarity: (json['statClarity'] as num?)?.toInt(),
  statCharisma: (json['statCharisma'] as num?)?.toInt(),
  statWillpower: (json['statWillpower'] as num?)?.toInt(),
);

Map<String, dynamic> _$CustomPremadeHabitDtoToJson(
  _CustomPremadeHabitDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'isBadHabit': instance.isBadHabit,
  'acceptedUnitType': _$UnitTypeEnumMap[instance.acceptedUnitType]!,
  'unitId': instance.unitId,
  'intervalId': instance.intervalId,
  'categoryType': _$HabitCategoryTypeEnumMap[instance.categoryType]!,
  'iconCode': instance.iconCode,
  'numberOfUsers': instance.numberOfUsers,
  'authorId': instance.authorId,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
  'unit': instance.unit,
  'interval': instance.interval,
  'customBannerImageFilename': instance.customBannerImageFilename,
  'statStrength': instance.statStrength,
  'statIntelligence': instance.statIntelligence,
  'statSocial': instance.statSocial,
  'statVitality': instance.statVitality,
  'statClarity': instance.statClarity,
  'statCharisma': instance.statCharisma,
  'statWillpower': instance.statWillpower,
};

const _$UnitTypeEnumMap = {
  UnitType.weight: 'weight',
  UnitType.time: 'time',
  UnitType.length: 'length',
  UnitType.volume: 'volume',
  UnitType.custom: 'custom',
  UnitType.times: 'times',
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

_CustomPremadeHabitUnitDto _$CustomPremadeHabitUnitDtoFromJson(
  Map<String, dynamic> json,
) => _CustomPremadeHabitUnitDto(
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

Map<String, dynamic> _$CustomPremadeHabitUnitDtoToJson(
  _CustomPremadeHabitUnitDto instance,
) => <String, dynamic>{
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

_CustomPremadeHabitIntervalDto _$CustomPremadeHabitIntervalDtoFromJson(
  Map<String, dynamic> json,
) => _CustomPremadeHabitIntervalDto(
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

Map<String, dynamic> _$CustomPremadeHabitIntervalDtoToJson(
  _CustomPremadeHabitIntervalDto instance,
) => <String, dynamic>{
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
