import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_completion_dto.dart';
import 'package:scope/features/goals/domain/usecases/handle_goal_post_completion_usecase.dart';
import 'package:scope/features/goals/domain/usecases/notification/reconcile_retrospection_notifications_usecase.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

// post-completion handler returns the parent to recurse on, we call ourselves
@injectable
class TriggerGoalCompletionUsecase implements UseCase<void, GoalCompletionDto> {
  TriggerGoalCompletionUsecase(
    this._goalRepository,
    this._userRepository,
    this._completionEventService,
    this._analyticsService,
    this._handleGoalPostCompletionUseCase,
    this._reconcileRetrospectionNotifications,
  );

  final GoalRepository _goalRepository;
  final UserRepository _userRepository;
  final UserEventQueuer _completionEventService;
  final AnalyticsService _analyticsService;
  final HandleGoalPostCompletionUseCase _handleGoalPostCompletionUseCase;
  final ReconcileRetrospectionNotificationsUseCase
  _reconcileRetrospectionNotifications;

  @override
  Future<Result<void>> call(GoalCompletionDto dto) async {
    LoggerService.logDebug(
      'TriggerGoalCompletionUsecase: setting completion goal=${dto.goal.id} '
      'isCompleted=${dto.isCompleted} '
      'hasParent=${dto.goal.parentGoal != null} '
      'isPremade=${dto.goal.premadeGoalId != null} '
      'periodType=${dto.goal.timePeriod.timePeriodType.name}',
    );
    try {
      if (dto.isCompleted && dto.goal.parentGoal != null) {
        final accessibilityCheck = await _validateAccessibility(dto.goal);
        if (accessibilityCheck is Failure) {
          return accessibilityCheck;
        }
      }

      final updateResult = await _goalRepository.update(
        dto.goal.copyWith(isCompleted: dto.isCompleted),
      );
      switch (updateResult) {
        case Failure(:final message):
          return Failure<void>(message);
        case Success():
          break;
      }

      // completed goals don't need a reflection reminder, un-complete restores it
      await _syncRetrospectionForCompletionChange(dto);

      // premade sibling creation plus parent auto-complete check
      if (dto.isCompleted && dto.goal.parentGoal != null) {
        final parentToAutoComplete = await _handleGoalPostCompletionUseCase(
          completedGoal: dto.goal,
          parentGoal: dto.goal.parentGoal!,
        );
        if (parentToAutoComplete != null) {
          // recursion is bounded by goal depth and breaks on failure
          final recursiveResult = await call(
            GoalCompletionDto(
              goal: parentToAutoComplete,
              isCompleted: true,
            ),
          );
          if (recursiveResult is Failure) {
            LoggerService.logError(
              'Failed to auto-complete parent goal: '
              '${parentToAutoComplete.id}',
            );
          }
        }
      }

      // only premade goals grant rewards, stops farming via trivial custom goals
      final isPremade = dto.goal.premadeGoalId != null;
      if (isPremade && dto.goal.isCompleted != dto.isCompleted) {
        final reward = ExpCalculationService.goalCompletionReward(
          dto.goal.timePeriod.timePeriodType,
        );
        final sign = dto.isCompleted ? 1 : -1;
        final expAmount = reward.exp * sign;
        final goldAmount = reward.gold * sign;
        await _userRepository.grantExp(expAmount);
        await _userRepository.grantGold(goldAmount);

        await _completionEventService.queueGrantRewardEvent(
          goldAmount: goldAmount,
          expAmount: expAmount,
          reason: RewardReason.goalCompletion,
        );
      }

      if (dto.isCompleted) {
        final daysToComplete = MockableDate.localNow()
            .difference(dto.goal.createdAt)
            .inDays;

        unawaited(
          _analyticsService.logEvent(
            AnalyticsEvent.goalCompleted(
              hadSubGoals: dto.goal.subGoals.isNotEmpty,
              daysToComplete: daysToComplete,
            ),
          ),
        );
      }

      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to complete goal';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }

  // reconcile cancels then reschedules, completed goals drop out automatically
  Future<void> _syncRetrospectionForCompletionChange(
    GoalCompletionDto dto,
  ) async {
    await _reconcileRetrospectionNotifications();
  }

  Future<Result<void>> _validateAccessibility(Goal goal) async {
    final parent = goal.parentGoal!;

    if (parent.allowUnorderedCompletion) {
      return const Success(null);
    }

    final parentResult = await _goalRepository.getHydratedById(parent.id);
    if (parentResult is Failure) {
      return const Failure('Failed to validate sub-goal accessibility');
    }

    final hydratedParent = parentResult.getValue();
    if (hydratedParent == null) {
      return const Failure('Parent goal not found');
    }

    if (!goal.isAccessible(hydratedParent.subGoals)) {
      return const Failure(
        'Sub-goal is not yet accessible - complete previous sub-goals first',
      );
    }

    return const Success(null);
  }
}
