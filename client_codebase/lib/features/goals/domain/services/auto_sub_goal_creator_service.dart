import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/services/goal_period_validation_service.dart';
import 'package:scope/features/goals/domain/utils/sub_goal_name_generator.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

// custom goals only, premade goals already carry their own hierarchy
@injectable
class AutoSubGoalCreatorService {
  AutoSubGoalCreatorService(
    this._goalRepository,
    this._timePeriodRepository,
    this._goalPeriodValidationService,
    this._unitOfWork,
  );

  final GoalRepository _goalRepository;
  final TimePeriodRepository _timePeriodRepository;
  final GoalPeriodValidationService _goalPeriodValidationService;
  final UnitOfWork _unitOfWork;

  Future<Result<String>> findOrCreateIntermediateSubGoal({
    required Goal parentGoal,
    required Task task,
  }) async {
    final taskPeriodType = task.timePeriod.timePeriodType;
    final goalPeriodType = parentGoal.timePeriod.timePeriodType;

    if (_goalPeriodValidationService.canLinkTaskToGoal(
      taskPeriodType,
      goalPeriodType,
    )) {
      return Success(parentGoal.id);
    }

    final intermediateTypes = _goalPeriodValidationService
        .requiredIntermediateSubGoals(
          taskPeriodType,
          goalPeriodType,
        );

    if (intermediateTypes == null) {
      return Failure(
        'Cannot link ${taskPeriodType.name} task to '
        '${goalPeriodType.name} goal - task period is coarser than goal',
      );
    }

    if (intermediateTypes.isEmpty) {
      return Success(parentGoal.id);
    }

    try {
      return await _unitOfWork.transaction(() async {
        // walk the chain, find or create at each level
        var currentParent = parentGoal;

        for (final intermediateType in intermediateTypes) {
          final subGoalResult = await _findOrCreateSubGoal(
            parentGoal: currentParent,
            subGoalPeriodType: intermediateType,
            taskDate: task.timePeriod.timeValue,
          );

          switch (subGoalResult) {
            case Failure(:final message):
              throw Exception(message);
            case Success(:final value):
              currentParent = value;
          }
        }

        return Success(currentParent.id);
      });
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create intermediate sub-goal';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Future<Result<Goal>> _findOrCreateSubGoal({
    required Goal parentGoal,
    required TimePeriodType subGoalPeriodType,
    required DateTime taskDate,
  }) async {
    final parentResult = await _goalRepository.getHydratedById(parentGoal.id);
    if (parentResult is Failure) {
      return const Failure('Failed to hydrate parent goal for sub-goal lookup');
    }

    final hydratedParent = parentResult.getValue();
    if (hydratedParent == null) {
      return const Failure('Parent goal not found');
    }

    final normalizedDate = taskDate.getStartOfTimePeriod(subGoalPeriodType);

    for (final existingSubGoal in hydratedParent.subGoals) {
      if (existingSubGoal.timePeriod.timePeriodType == subGoalPeriodType) {
        final existingStart = existingSubGoal.timePeriod.timeValue
            .getStartOfTimePeriod(subGoalPeriodType);
        if (existingStart == normalizedDate) {
          return Success(existingSubGoal);
        }
      }
    }

    return _createIntermediateSubGoal(
      parentGoal: hydratedParent,
      periodType: subGoalPeriodType,
      periodStart: normalizedDate,
    );
  }

  Future<Result<Goal>> _createIntermediateSubGoal({
    required Goal parentGoal,
    required TimePeriodType periodType,
    required DateTime periodStart,
  }) async {
    final timePeriodResult = await _timePeriodRepository
        .handleTimePeriodInitialization(
          timePeriodType: periodType,
          timePeriodValue: periodStart,
        );
    if (timePeriodResult is Failure) {
      return const Failure('Failed to initialize time period for sub-goal');
    }
    final timePeriod = timePeriodResult.getValue()!;

    final subGoal = Goal.subGoal(
      parentGoalId: parentGoal.id,
      timePeriod: timePeriod,
      started: MockableDate.localNow(),
      name: generateSubGoalName(periodType, periodStart),
      isContainer: true,
      categoryType: parentGoal.categoryType,
      sortOrder: parentGoal.subGoals.length,
    );

    final createResult = await _goalRepository.create(subGoal);
    if (createResult is Failure) {
      return const Failure('Failed to create intermediate sub-goal');
    }

    return Success(subGoal);
  }
}
