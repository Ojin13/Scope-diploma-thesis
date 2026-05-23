import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/services/early_sub_goal_unlock_service.dart';
import 'package:scope/features/goals/domain/services/premade_task_creator_service.dart';
import 'package:scope/features/goals/domain/usecases/dto/create_next_sub_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/notification/reconcile_retrospection_notifications_usecase.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

// anchor either comes from the caller or gets auto-resolved from parent start
// plus template offset. if ordered, recursively creates the first child.
@injectable
class CreateNextSubGoalUseCase implements UseCase<Goal, CreateNextSubGoalDto> {
  CreateNextSubGoalUseCase(
    this._goalRepository,
    this._timePeriodRepository,
    this._premadeTaskCreatorService,
    this._unitOfWork,
    this._earlySubGoalUnlockService,
    this._reconcileRetrospectionNotifications,
    this._analyticsService,
  );

  final GoalRepository _goalRepository;
  final TimePeriodRepository _timePeriodRepository;
  final PremadeTaskCreatorService _premadeTaskCreatorService;
  final UnitOfWork _unitOfWork;
  final EarlySubGoalUnlockService _earlySubGoalUnlockService;
  final ReconcileRetrospectionNotificationsUseCase
  _reconcileRetrospectionNotifications;
  final AnalyticsService _analyticsService;

  @override
  Future<Result<Goal>> call(CreateNextSubGoalDto dto) async {
    LoggerService.logDebug(
      'CreateNextSubGoalUseCase: creating sub-goal parent=${dto.parentGoal.id} '
      'premadeSubGoal=${dto.premadeSubGoal.id} '
      'periodType=${dto.premadeSubGoal.timePeriodType.name} '
      'hasExplicitAnchor=${dto.anchor != null}',
    );
    try {
      final result = await _unitOfWork.transaction(() async {
        final parentGoal = dto.parentGoal;
        final premadeSubGoal = dto.premadeSubGoal;
        final anchor =
            dto.anchor ??
            await _resolveAnchor(
              parentGoal: parentGoal,
              premadeSubGoal: premadeSubGoal,
            );

        final timePeriod = await _normalizeToTimePeriod(
          anchor: anchor,
          periodType: premadeSubGoal.timePeriodType,
        );

        final goal = await _createGoal(
          premadeGoal: premadeSubGoal,
          timePeriod: timePeriod,
          category: premadeSubGoal.categoryType,
          parentGoalId: parentGoal.id,
          started: anchor,
        );

        await _premadeTaskCreatorService.createTasksForGoal(
          premadeTasks: premadeSubGoal.connectedTasks,
          goalId: goal.id,
          parentTimePeriod: timePeriod,
        );

        await _premadeTaskCreatorService.createInfocardsForGoal(
          premadeInfocards: premadeSubGoal.connectedInfocards,
          goalId: goal.id,
          parentTimePeriod: timePeriod,
        );

        await _createFirstAccessibleChild(
          parentGoal: goal,
          premadeGoal: premadeSubGoal,
          anchor: anchor,
        );

        await _reconcileRetrospectionNotifications();

        return Success(goal);
      });

      // only auto-unlock paths fire analytics, explicit anchors stay silent
      // so clone doesn't fan out to hundreds of events on deep templates
      if (dto.anchor == null) {
        unawaited(
          _analyticsService.logEvent(
            AnalyticsEvent.premadeSubGoalUnlocked(
              timePeriodType: dto.premadeSubGoal.timePeriodType,
            ),
          ),
        );
      }

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create next sub-goal';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  // day level always uses plannedStart so multi-day unlocks sequence right.
  // other levels clamp to now to keep sub-goals out of past periods.
  Future<DateTime> _resolveAnchor({
    required Goal parentGoal,
    required PremadeGoal premadeSubGoal,
  }) async {
    final plannedStart = await _earlySubGoalUnlockService.calculatePlannedStart(
      parentGoal: parentGoal,
      premadeSubGoal: premadeSubGoal,
    );

    if (plannedStart == null) {
      return MockableDate.localNow();
    }

    if (premadeSubGoal.timePeriodType == TimePeriodType.day) {
      return plannedStart;
    }

    final now = MockableDate.localNow();
    return now.isAfter(plannedStart) ? now : plannedStart;
  }

  Future<TimePeriod> _normalizeToTimePeriod({
    required DateTime anchor,
    required TimePeriodType periodType,
  }) async {
    final normalizedDate = anchor.getStartOfTimePeriod(periodType);
    final result = await _timePeriodRepository.handleTimePeriodInitialization(
      timePeriodType: periodType,
      timePeriodValue: normalizedDate,
    );

    switch (result) {
      case Failure(:final message):
        throw Exception('Failed to initialize time period: $message');
      case Success(:final value):
        return value;
    }
  }

  Future<Goal> _createGoal({
    required PremadeGoal premadeGoal,
    required TimePeriod timePeriod,
    required GoalCategoryType category,
    required String parentGoalId,
    required DateTime started,
  }) async {
    final goalId = createUuid();

    final goal = Goal(
      id: goalId,
      name: premadeGoal.name,
      description: premadeGoal.description,
      timePeriod: timePeriod,
      categoryType: category,
      isCompleted: false,
      isDeleted: false,
      started: started,
      allowUnorderedCompletion: premadeGoal.allowUnorderedCompletion,
      isContainer: premadeGoal.isContainer,
      imagePath: premadeGoal.imagePath,
      premadeGoalId: premadeGoal.id,
      parentGoal: Goal.empty(parentGoalId),
      sortOrder: premadeGoal.sortOrder,
      premadeDungeonId: premadeGoal.premadeDungeonId,
      createdAt: MockableDate.localNow(),
    );

    final result = await _goalRepository.create(goal);
    if (result is Failure) {
      throw Exception('Failed to create goal: ${premadeGoal.name}');
    }

    return goal;
  }

  // ordered: create only the first. unordered: create all with offset anchors.
  Future<void> _createFirstAccessibleChild({
    required Goal parentGoal,
    required PremadeGoal premadeGoal,
    required DateTime anchor,
  }) async {
    if (premadeGoal.subGoals.isEmpty) return;

    if (premadeGoal.allowUnorderedCompletion) {
      for (final premadeChild in premadeGoal.subGoals) {
        final childAnchor = anchor.advanceBy(
          premadeChild.timePeriodType,
          premadeChild.timePeriodOffset,
        );
        await call(
          CreateNextSubGoalDto(
            parentGoal: parentGoal,
            premadeSubGoal: premadeChild,
            anchor: childAnchor,
          ),
        );
      }
    } else {
      await call(
        CreateNextSubGoalDto(
          parentGoal: parentGoal,
          premadeSubGoal: premadeGoal.subGoals.first,
          anchor: anchor,
        ),
      );
    }
  }
}
