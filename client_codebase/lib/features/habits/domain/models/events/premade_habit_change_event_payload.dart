import 'package:freezed_annotation/freezed_annotation.dart';

part 'premade_habit_change_event_payload.g.dart';
part 'premade_habit_change_event_payload.freezed.dart';

@freezed
abstract class PremadeHabitChangeEventPayload
    with _$PremadeHabitChangeEventPayload {
  factory PremadeHabitChangeEventPayload({
    required String habitId,
    required bool isAdded,
  }) = _PremadeHabitChangeEventPayload;

  factory PremadeHabitChangeEventPayload.fromJson(
    Map<String, dynamic> json,
  ) => _$PremadeHabitChangeEventPayloadFromJson(json);
}
