import 'package:freezed_annotation/freezed_annotation.dart';

part 'premade_goal_change_event_payload.g.dart';
part 'premade_goal_change_event_payload.freezed.dart';

@freezed
abstract class PremadeGoalChangeEventPayload
    with _$PremadeGoalChangeEventPayload {
  factory PremadeGoalChangeEventPayload({
    required String goalId,
    required bool isAdded,
  }) = _PremadeGoalChangeEventPayload;

  factory PremadeGoalChangeEventPayload.fromJson(
    Map<String, dynamic> json,
  ) => _$PremadeGoalChangeEventPayloadFromJson(json);
}
