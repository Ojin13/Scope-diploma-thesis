// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'real_life_stats_updated_event_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RealLifeStatsUpdatedEventPayload _$RealLifeStatsUpdatedEventPayloadFromJson(
  Map<String, dynamic> json,
) => _RealLifeStatsUpdatedEventPayload(
  realLifeStrength: (json['realLifeStrength'] as num).toInt(),
  realLifeIntelligence: (json['realLifeIntelligence'] as num).toInt(),
  realLifeSocial: (json['realLifeSocial'] as num).toInt(),
  realLifeVitality: (json['realLifeVitality'] as num).toInt(),
  realLifeClarity: (json['realLifeClarity'] as num).toInt(),
  realLifeCharisma: (json['realLifeCharisma'] as num).toInt(),
  realLifeWillpower: (json['realLifeWillpower'] as num).toInt(),
);

Map<String, dynamic> _$RealLifeStatsUpdatedEventPayloadToJson(
  _RealLifeStatsUpdatedEventPayload instance,
) => <String, dynamic>{
  'realLifeStrength': instance.realLifeStrength,
  'realLifeIntelligence': instance.realLifeIntelligence,
  'realLifeSocial': instance.realLifeSocial,
  'realLifeVitality': instance.realLifeVitality,
  'realLifeClarity': instance.realLifeClarity,
  'realLifeCharisma': instance.realLifeCharisma,
  'realLifeWillpower': instance.realLifeWillpower,
};
