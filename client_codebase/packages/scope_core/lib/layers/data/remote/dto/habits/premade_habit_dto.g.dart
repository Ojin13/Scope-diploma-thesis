// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_habit_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PremadeHabitDto _$PremadeHabitDtoFromJson(
  Map<String, dynamic> json,
) => _PremadeHabitDto(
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
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
  isArchived: json['isArchived'] as bool? ?? false,
  isGoalExclusive: json['isGoalExclusive'] as bool? ?? false,
  bannerImageLocalPath: json['bannerImageLocalPath'] as String?,
  customBannerImageFilename: json['customBannerImageFilename'] as String?,
  authorId: json['authorId'] as String?,
  statStrength: (json['statStrength'] as num?)?.toInt(),
  statIntelligence: (json['statIntelligence'] as num?)?.toInt(),
  statSocial: (json['statSocial'] as num?)?.toInt(),
  statVitality: (json['statVitality'] as num?)?.toInt(),
  statClarity: (json['statClarity'] as num?)?.toInt(),
  statCharisma: (json['statCharisma'] as num?)?.toInt(),
  statWillpower: (json['statWillpower'] as num?)?.toInt(),
);

Map<String, dynamic> _$PremadeHabitDtoToJson(_PremadeHabitDto instance) =>
    <String, dynamic>{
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
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'isArchived': instance.isArchived,
      'isGoalExclusive': instance.isGoalExclusive,
      'bannerImageLocalPath': instance.bannerImageLocalPath,
      'customBannerImageFilename': instance.customBannerImageFilename,
      'authorId': instance.authorId,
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
