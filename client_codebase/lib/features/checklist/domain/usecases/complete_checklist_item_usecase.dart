import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/app/services/idempotency_key_builder.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/checklist/domain/models/checklist_item.dart';
import 'package:scope/features/checklist/domain/repository/checklist_item_repository.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_item_type.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';
import 'package:scope_core/services/analytics/analytics_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

// idempotent, skips rewards if already complete
@injectable
class CompleteChecklistItemUseCase {
  CompleteChecklistItemUseCase(
    this._checklistItemRepository,
    this._userRepository,
    this._analyticsService,
    this._userEventQueuer,
  );

  final ChecklistItemRepository _checklistItemRepository;
  final UserRepository _userRepository;
  final AnalyticsService _analyticsService;
  final UserEventQueuer _userEventQueuer;

  Future<Result<void>> call(ChecklistItemType itemType) async {
    LoggerService.logDebug(
      'CompleteChecklistItemUseCase: completing item type=${itemType.name}',
    );
    try {
      final result = await _checklistItemRepository.markComplete(itemType);

      switch (result) {
        case Success(:final value):
          if (!value) {
            return const Success(null);
          }

          final definition = checklistDefinitions[itemType]!;
          final goldReward = definition.goldReward;
          final expReward = definition.expReward;

          if (goldReward > 0) {
            final goldResult = await _userRepository.grantGold(goldReward);
            if (goldResult is Failure) {
              LoggerService.logWarning(
                'Failed to grant $goldReward gold for checklist item: '
                '${itemType.name}',
              );
            }
          }

          if (expReward > 0) {
            final expResult = await _userRepository.grantExp(expReward);
            if (expResult is Failure) {
              LoggerService.logWarning(
                'Failed to grant $expReward exp for checklist item: '
                '${itemType.name}',
              );
            }
          }

          if (goldReward > 0 || expReward > 0) {
            await _userEventQueuer.queueGrantRewardEvent(
              goldAmount: goldReward,
              expAmount: expReward,
              reason: RewardReason.checklistCompletion,
              idempotencyKey: IdempotencyKeyBuilder.checklistCompletion(
                itemType.name,
              ),
            );
          }

          // funnel metadata for GA4 activation funnel
          final stepNumber = definition.displayOrder;
          final totalCompleted = await _countCompletedItems();
          final hoursSinceAccountCreated = await _hoursSinceAccountCreated();

          unawaited(
            _analyticsService.logEvent(
              AnalyticsEvent.checklistItemCompleted(
                item: itemType,
                stepNumber: stepNumber,
                totalCompleted: totalCompleted,
                hoursSinceAccountCreated: hoursSinceAccountCreated,
              ),
            ),
          );

          return const Success(null);
        case Failure(:final message):
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to complete checklist item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  // falls back to 0, analytics must not block the flow
  Future<int> _countCompletedItems() async {
    final snapshotResult = await _checklistItemRepository.getSnapshot();
    return switch (snapshotResult) {
      Success<List<ChecklistItem>>(:final value) =>
        value.where((item) => item.isCompleted).length,
      Failure() => 0,
    };
  }

  // 0 on failure so analytics degrades gracefully
  Future<int> _hoursSinceAccountCreated() async {
    final userResult = await _userRepository.getCurrentUser();
    return switch (userResult) {
      Success(:final value) when value != null =>
        MockableDate.localNow().difference(value.createdAt).inHours,
      _ => 0,
    };
  }
}
