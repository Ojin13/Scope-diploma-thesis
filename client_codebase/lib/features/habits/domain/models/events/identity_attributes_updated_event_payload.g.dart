// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'identity_attributes_updated_event_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IdentityAttributesUpdatedEventPayload
_$IdentityAttributesUpdatedEventPayloadFromJson(Map<String, dynamic> json) =>
    _IdentityAttributesUpdatedEventPayload(
      armor: (json['armor'] as num).toInt(),
      strength: (json['strength'] as num).toInt(),
      intelligence: (json['intelligence'] as num).toInt(),
      speed: (json['speed'] as num).toInt(),
      luck: (json['luck'] as num).toInt(),
      vitality: (json['vitality'] as num).toInt(),
    );

Map<String, dynamic> _$IdentityAttributesUpdatedEventPayloadToJson(
  _IdentityAttributesUpdatedEventPayload instance,
) => <String, dynamic>{
  'armor': instance.armor,
  'strength': instance.strength,
  'intelligence': instance.intelligence,
  'speed': instance.speed,
  'luck': instance.luck,
  'vitality': instance.vitality,
};
