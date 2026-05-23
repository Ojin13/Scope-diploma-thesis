// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OnboardingProfile _$OnboardingProfileFromJson(Map<String, dynamic> json) =>
    _OnboardingProfile(
      focusAreas:
          (json['focusAreas'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$RealLifeStatTypeEnumMap, e))
              .toList() ??
          const [],
      experienceLevel: $enumDecodeNullable(
        _$OnboardingExperienceLevelEnumMap,
        json['experienceLevel'],
      ),
      gender: $enumDecodeNullable(_$OnboardingGenderEnumMap, json['gender']),
      birthYear: (json['birthYear'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OnboardingProfileToJson(_OnboardingProfile instance) =>
    <String, dynamic>{
      'focusAreas': instance.focusAreas
          .map((e) => _$RealLifeStatTypeEnumMap[e]!)
          .toList(),
      'experienceLevel':
          _$OnboardingExperienceLevelEnumMap[instance.experienceLevel],
      'gender': _$OnboardingGenderEnumMap[instance.gender],
      'birthYear': instance.birthYear,
    };

const _$RealLifeStatTypeEnumMap = {
  RealLifeStatType.strength: 'strength',
  RealLifeStatType.intelligence: 'intelligence',
  RealLifeStatType.social: 'social',
  RealLifeStatType.vitality: 'vitality',
  RealLifeStatType.clarity: 'clarity',
  RealLifeStatType.charisma: 'charisma',
  RealLifeStatType.willpower: 'willpower',
};

const _$OnboardingExperienceLevelEnumMap = {
  OnboardingExperienceLevel.beginner: 'beginner',
  OnboardingExperienceLevel.intermediate: 'intermediate',
  OnboardingExperienceLevel.advanced: 'advanced',
};

const _$OnboardingGenderEnumMap = {
  OnboardingGender.male: 'male',
  OnboardingGender.female: 'female',
  OnboardingGender.other: 'other',
};
