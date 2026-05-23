import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/time_period/domain/services/child_time_period_resolver.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

class EarlyUnlockInfo {
  EarlyUnlockInfo({
    required this.plannedStart,
    required this.goldCost,
    required this.isEarlyUnlock,
  });

  final DateTime plannedStart;
  // 0 if on time or within grace period
  final int goldCost;
  final bool isEarlyUnlock;
}

// cost formula: max(0, daysSkipped - 1) * 5 gold
@injectable
class EarlySubGoalUnlockService {
  EarlySubGoalUnlockService(this._timePeriodRepository);

  final TimePeriodRepository _timePeriodRepository;

  // journals are optional, don't gate unlock
  static bool isPreviousSiblingFullyComplete(Goal previousSibling) =>
      previousSibling.isCompleted &&
      previousSibling.isContentCompleteHierarchically;

  static const int goldPerDay = 5;

  static const int graceDays = 1;

  int calculateEarlyUnlockCost({
    required DateTime plannedStart,
    required DateTime now,
  }) {
    if (!now.isBefore(plannedStart)) {
      return 0;
    }

    final daysSkipped = plannedStart.difference(now).inDays;
    final paidDays = daysSkipped - graceDays;

    if (paidDays <= 0) {
      return 0;
    }

    return paidDays * goldPerDay;
  }

  Future<EarlyUnlockInfo?> getUnlockInfo({
    required Goal parentGoal,
    required PremadeGoal premadeSubGoal,
  }) async {
    try {
      final plannedStart = await calculatePlannedStart(
        parentGoal: parentGoal,
        premadeSubGoal: premadeSubGoal,
      );

      if (plannedStart == null) {
        return null;
      }

      final now = MockableDate.localNow();
      final goldCost = calculateEarlyUnlockCost(
        plannedStart: plannedStart,
        now: now,
      );

      return EarlyUnlockInfo(
        plannedStart: plannedStart,
        goldCost: goldCost,
        isEarlyUnlock: now.isBefore(plannedStart),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to get early unlock info for ${premadeSubGoal.id}',
        e,
        stackTrace,
      );
      return null;
    }
  }

  Future<DateTime?> calculatePlannedStart({
    required Goal parentGoal,
    required PremadeGoal premadeSubGoal,
  }) async {
    final parentTimePeriod = parentGoal.timePeriod;
    final parentTimePeriodType = parentGoal.timePeriod.timePeriodType;

    final resolvedResult = await resolveChildTimePeriod(
      childPeriodType: premadeSubGoal.timePeriodType,
      childOffset: premadeSubGoal.timePeriodOffset,
      entityName: premadeSubGoal.name,
      parentTimePeriod: parentTimePeriod,
      parentTimePeriodType: parentTimePeriodType,
      anchor: parentGoal.started,
      timePeriodRepository: _timePeriodRepository,
    );

    switch (resolvedResult) {
      case Failure():
        return null;
      case Success(:final value):
        return value.timePeriod.timeValue;
    }
  }
}
