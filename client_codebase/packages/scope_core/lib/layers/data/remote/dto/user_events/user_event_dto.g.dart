// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_event_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserEventDto _$UserEventDtoFromJson(Map<String, dynamic> json) =>
    _UserEventDto(
      id: json['id'] as String,
      eventType: $enumDecode(_$UserEventTypeEnumMap, json['eventType']),
      eventData: json['eventData'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$UserEventDtoToJson(_UserEventDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'eventType': _$UserEventTypeEnumMap[instance.eventType]!,
      'eventData': instance.eventData,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$UserEventTypeEnumMap = {
  UserEventType.premadeHabitChange: 'premadeHabitChange',
  UserEventType.grantReward: 'grantReward',
  UserEventType.checklistCompleted: 'checklistCompleted',
  UserEventType.usernameChanged: 'usernameChanged',
  UserEventType.identityAttributesUpdated: 'identityAttributesUpdated',
  UserEventType.realLifeStatsUpdated: 'realLifeStatsUpdated',
  UserEventType.premadeGoalChange: 'premadeGoalChange',
};
