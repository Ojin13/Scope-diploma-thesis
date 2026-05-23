import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/events/grant_reward_event_payload.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

// Queues grant reward events. If a new event has the same reason and
// exact opposite amounts as a queued one (e.g. complete then uncomplete
// before sync), the existing event is deleted and no new event is created.
@lazySingleton
class UserEventQueuer {
  UserEventQueuer(this._userEventRepository);
  final UserEventRepository _userEventRepository;

  // idempotencyKey is the server-side dedup key. Pass an IdempotencyKeyBuilder
  // value for once-per-entity reasons (shop purchase, achievement) to catch
  // cross-device duplicates. Pass null for repeatable/toggleable reasons - the
  // queuer falls back to the UserEvent UUID (same-device dedup only).
  Future<void> queueGrantRewardEvent({
    required int goldAmount,
    required int expAmount,
    required RewardReason reason,
    int silverAmount = 0,
    String? idempotencyKey,
  }) async {
    if (await _deleteConflictingRewardEvent(
      goldAmount: goldAmount,
      expAmount: expAmount,
      silverAmount: silverAmount,
      reason: reason,
    )) {
      return;
    }

    final eventId = createUuid();
    final effectiveKey = idempotencyKey ?? eventId;

    final payload = GrantRewardEventPayload(
      goldAmount: goldAmount,
      expAmount: expAmount,
      silverAmount: silverAmount,
      reason: reason,
      occurredAt: MockableDate.utcNow(),
      idempotencyKey: effectiveKey,
    );

    final createResult = await _userEventRepository.create(
      UserEvent(
        id: eventId,
        eventType: UserEventType.grantReward,
        eventData: jsonEncode(payload.toJson()),
        isDeleted: false,
      ),
    );
    switch (createResult) {
      case Failure(:final message):
        LoggerService.logError(
          'Failed to create grant reward event',
          message,
          StackTrace.current,
        );
      case Success():
        break;
    }
  }

  // Deletes a queued event with the same reason and exact opposite amounts.
  // Returns true if one was deleted.
  Future<bool> _deleteConflictingRewardEvent({
    required int goldAmount,
    required int expAmount,
    required int silverAmount,
    required RewardReason reason,
  }) async {
    final eventsResult = await _userEventRepository.getSnapshot();

    switch (eventsResult) {
      case Failure(:final message):
        LoggerService.logError(
          'Failed to get existing events for conflict check',
          message,
          StackTrace.current,
        );
        return false;

      case Success(:final value):
        for (final event in value) {
          if (event.eventType != UserEventType.grantReward) {
            continue;
          }

          try {
            final data = jsonDecode(event.eventData) as Map<String, dynamic>;
            final payload = GrantRewardEventPayload.fromJson(data);

            if (payload.reason == reason &&
                payload.goldAmount == -goldAmount &&
                payload.expAmount == -expAmount &&
                payload.silverAmount == -silverAmount) {
              final deleteResult = await _userEventRepository.deleteByIds(
                [event.id],
              );
              switch (deleteResult) {
                case Success():
                  LoggerService.logDebug(
                    'Deleted conflicting reward event ${event.id} '
                    '(reason: $reason, gold: ${payload.goldAmount}, '
                    'exp: ${payload.expAmount})',
                  );
                  return true;
                case Failure(:final message):
                  LoggerService.logError(
                    'Failed to delete conflicting reward event',
                    message,
                    StackTrace.current,
                  );
                  return false;
              }
            }
          } on Exception catch (e, stackTrace) {
            LoggerService.logError(
              'Failed to parse reward event for conflict check, '
              'event id: ${event.id}',
              e,
              stackTrace,
            );
          }
        }
        return false;
    }
  }
}
