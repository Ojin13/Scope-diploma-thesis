import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/repository/goal_habit_connector_repository.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart';
import 'package:scope/features/goals/domain/usecases/dto/add_goal_period_dto.dart';
import 'package:scope/features/goals/domain/usecases/notification/reconcile_retrospection_notifications_usecase.dart';
import 'package:scope/features/goals/domain/utils/sub_goal_name_generator.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// single-period roots get restructured into containers on the first add
@injectable
class AddGoalPeriodUsecase implements UseCase<void, AddGoalPeriodDto> {
  AddGoalPeriodUsecase(
    this._goalRepository,
    this._timePeriodRepository,
    this._taskGoalConnectorRepository,
    this._goalHabitConnectorRepository,
    this._unitOfWork,
    this._reconcileRetrospectionNotifications,
  );

  final GoalRepository _goalRepository;
  final TimePeriodRepository _timePeriodRepository;
  final TaskGoalConnectorRepository _taskGoalConnectorRepository;
  final GoalHabitConnectorRepository _goalHabitConnectorRepository;
  final UnitOfWork _unitOfWork;
  final ReconcileRetrospectionNotificationsUseCase
  _reconcileRetrospectionNotifications;

  @override
  Future<Result<void>> call(AddGoalPeriodDto dto) async {
    LoggerService.logDebug(
      'AddGoalPeriodUsecase: adding period to goal=${dto.rootGoal.id} '
      'periodType=${dto.rootGoal.timePeriod.timePeriodType.name} '
      'isRootParent=${dto.rootGoal.isRootParent}',
    );
    try {
      final hydratedResult = await _goalRepository.getHydratedById(
        dto.rootGoal.id,
      );
      if (hydratedResult is Failure) {
        return const Failure('Failed to load goal');
      }
      final rootGoal = hydratedResult.getValue();
      if (rootGoal == null) {
        return const Failure('Goal not found');
      }

      final txResult = await _unitOfWork.transaction(() async {
        if (rootGoal.isRootParent) {
          return _addPeriodToMultiPeriodGoal(rootGoal);
        }
        return _restructureSinglePeriodGoal(rootGoal);
      });

      // added period may change whether a descendant covers the root deadline
      if (txResult is Success) {
        unawaited(_reconcileRetrospectionNotifications());
      }
      return txResult;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to add goal period';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  // next period is measured from the root deadline, not the last sub-goal
  Future<Result<void>> _addPeriodToMultiPeriodGoal(Goal rootGoal) async {
    if (rootGoal.subGoals.isEmpty) {
      return const Failure(
        'Cannot add period to multi-period root with no sub-goals',
      );
    }

    final periodType = rootGoal.timePeriod.timePeriodType;

    final referenceEnd =
        rootGoal.deadline ??
        rootGoal.timePeriod.timeValue.getEndOfTimePeriod(periodType);
    final nextPeriodStart = referenceEnd.nextDay().getStartOfTimePeriod(
      periodType,
    );

    // reflection fields belong to the root, not sub-goals
    await _createSubGoal(
      parentGoalId: rootGoal.id,
      periodType: periodType,
      periodStart: nextPeriodStart,
      sortOrder: rootGoal.subGoals.length,
    );

    final newDeadline = nextPeriodStart.getEndOfTimePeriod(periodType);
    final updatedRoot = rootGoal.copyWith(deadline: newDeadline);
    final updateResult = await _goalRepository.update(updatedRoot);
    if (updateResult is Failure) {
      throw Exception('Failed to extend root goal deadline');
    }

    return const Success(null);
  }

  Future<Result<void>> _restructureSinglePeriodGoal(Goal rootGoal) async {
    final periodType = rootGoal.timePeriod.timePeriodType;

    final currentPeriodEnd = rootGoal.timePeriod.timeValue.getEndOfTimePeriod(
      periodType,
    );
    final nextPeriodStart = currentPeriodEnd.nextDay().getStartOfTimePeriod(
      periodType,
    );

    // period 1 mirrors the root's current state
    final period1Id = createUuid();
    final period1TimePeriod = await _initializeTimePeriod(
      periodType: periodType,
      periodStart: rootGoal.timePeriod.timeValue,
    );

    final period1 = Goal.subGoal(
      id: period1Id,
      parentGoalId: rootGoal.id,
      timePeriod: period1TimePeriod,
      started: rootGoal.started,
      deadline: currentPeriodEnd,
      name: generateSubGoalName(periodType, rootGoal.timePeriod.timeValue),
      description: rootGoal.description,
      isContainer: periodType == TimePeriodType.day,
    );

    final period1Result = await _goalRepository.create(period1);
    if (period1Result is Failure) {
      throw Exception('Failed to create Period 1 sub-goal');
    }

    for (final task in rootGoal.connectedTasks) {
      if (task.isDeleted) continue;
      await _taskGoalConnectorRepository.removeConnection(rootGoal.id, task.id);
      await _taskGoalConnectorRepository.addConnection(period1Id, task.id);
    }

    for (final habit in rootGoal.connectedHabits) {
      await _goalHabitConnectorRepository.removeConnection(
        rootGoal.id,
        habit.id,
      );
      await _goalHabitConnectorRepository.addConnection(period1Id, habit.id);
    }

    for (final subGoal in rootGoal.subGoals) {
      final updatedSubGoal = subGoal.copyWith(
        parentGoal: Goal.empty(period1Id),
      );
      final result = await _goalRepository.update(updatedSubGoal);
      if (result is Failure) {
        LoggerService.logError(
          'Failed to re-parent sub-goal ${subGoal.id} under Period 1',
        );
      }
    }

    await _createSubGoal(
      parentGoalId: rootGoal.id,
      periodType: periodType,
      periodStart: nextPeriodStart,
      sortOrder: 1,
    );

    final newDeadline = nextPeriodStart.getEndOfTimePeriod(periodType);
    final updatedRoot = rootGoal.copyWith(
      isRootParent: true,
      isContainer: true,
      deadline: newDeadline,
      description: '',
    );
    final updateResult = await _goalRepository.update(updatedRoot);
    if (updateResult is Failure) {
      throw Exception('Failed to update root goal as container');
    }

    return const Success(null);
  }

  Future<String> _createSubGoal({
    required String parentGoalId,
    required TimePeriodType periodType,
    required DateTime periodStart,
    required int sortOrder,
  }) async {
    final timePeriod = await _initializeTimePeriod(
      periodType: periodType,
      periodStart: periodStart,
    );

    final deadline = periodStart.getEndOfTimePeriod(periodType);

    final subGoal = Goal.subGoal(
      parentGoalId: parentGoalId,
      timePeriod: timePeriod,
      started: periodStart,
      deadline: deadline,
      name: generateSubGoalName(periodType, periodStart),
      isContainer: periodType == TimePeriodType.day,
      sortOrder: sortOrder,
    );
    final subGoalId = subGoal.id;

    final result = await _goalRepository.create(subGoal);
    if (result is Failure) {
      throw Exception('Failed to create sub-goal: ${subGoal.name}');
    }
    return subGoalId;
  }

  Future<TimePeriod> _initializeTimePeriod({
    required TimePeriodType periodType,
    required DateTime periodStart,
  }) async {
    final normalizedStart = periodStart.getStartOfTimePeriod(periodType);
    final result = await _timePeriodRepository.handleTimePeriodInitialization(
      timePeriodType: periodType,
      timePeriodValue: normalizedStart,
    );
    if (result is Failure) {
      throw Exception('Failed to initialize time period');
    }
    return result.getValue()!;
  }
}
