// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_habit_change_event_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PremadeHabitChangeEventPayload _$PremadeHabitChangeEventPayloadFromJson(
  Map<String, dynamic> json,
) => _PremadeHabitChangeEventPayload(
  habitId: json['habitId'] as String,
  isAdded: json['isAdded'] as bool,
);

Map<String, dynamic> _$PremadeHabitChangeEventPayloadToJson(
  _PremadeHabitChangeEventPayload instance,
) => <String, dynamic>{
  'habitId': instance.habitId,
  'isAdded': instance.isAdded,
};
