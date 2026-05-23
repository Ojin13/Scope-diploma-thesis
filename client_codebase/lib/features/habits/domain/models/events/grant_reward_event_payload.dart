import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';

part 'grant_reward_event_payload.g.dart';
part 'grant_reward_event_payload.freezed.dart';

@freezed
abstract class GrantRewardEventPayload with _$GrantRewardEventPayload {
  factory GrantRewardEventPayload({
    required int goldAmount,
    required int expAmount,
    required RewardReason reason,
    required DateTime occurredAt,
    @Default(0) int silverAmount,
    String? idempotencyKey,
  }) = _GrantRewardEventPayload;

  factory GrantRewardEventPayload.fromJson(Map<String, dynamic> json) =>
      _$GrantRewardEventPayloadFromJson(json);
}
