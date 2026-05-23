import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart';
import 'package:scope/features/goals/domain/services/auto_sub_goal_creator_service.dart';
import 'package:scope/features/goals/domain/services/goal_period_validation_service.dart';
import 'package:scope/features/goals/domain/usecases/dto/link_task_to_goal_dto.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class AddTaskToGoalUsecase implements UseCase<void, LinkTaskToGoalDto> {
  AddTaskToGoalUsecase(
    this._taskGoalConnectorRepository,
    this._goalRepository,
    this._taskRepository,
    this._goalPeriodValidationService,
    this._autoSubGoalCreatorService,
  );
  final TaskGoalConnectorRepository _taskGoalConnectorRepository;
  final GoalRepository _goalRepository;
  final TaskRepository _taskRepository;
  final GoalPeriodValidationService _goalPeriodValidationService;
  final AutoSubGoalCreatorService _autoSubGoalCreatorService;

  @override
  Future<Result<void>> call(LinkTaskToGoalDto dto) async {
    LoggerService.logDebug(
      'AddTaskToGoalUsecase: linking task=${dto.taskId} to goal=${dto.goalId}',
    );
    try {
      final goalResult = await _goalRepository.getHydratedById(dto.goalId);
      if (goalResult is Failure) {
        return const Failure('Failed to fetch goal');
      }
      final goal = goalResult.getValue();
      if (goal == null) {
        return const Failure('Goal not found');
      }

      final taskResult = await _taskRepository.getById(dto.taskId);
      if (taskResult is Failure) {
        return const Failure('Failed to fetch task');
      }
      final task = taskResult.getValue()!;

      final taskPeriodType = task.timePeriod.timePeriodType;
      final goalPeriodType = goal.timePeriod.timePeriodType;

      String targetGoalId;

      if (_goalPeriodValidationService.canLinkTaskToGoal(
        taskPeriodType,
        goalPeriodType,
      )) {
        targetGoalId = goal.id;
      } else {
        final intermediateTypes = _goalPeriodValidationService
            .requiredIntermediateSubGoals(
              taskPeriodType,
              goalPeriodType,
            );

        if (intermediateTypes == null) {
          return Failure(
            'Cannot add a ${taskPeriodType.name} task to a '
            '${goalPeriodType.name} goal',
          );
        }

        if (goal.premadeGoalId != null) {
          return Failure(
            'Cannot add a ${taskPeriodType.name} task to this '
            '${goalPeriodType.name} premade goal',
          );
        }

        final subGoalResult = await _autoSubGoalCreatorService
            .findOrCreateIntermediateSubGoal(
              parentGoal: goal,
              task: task,
            );

        switch (subGoalResult) {
          case Failure(:final message):
            return Failure(message);
          case Success(:final value):
            targetGoalId = value;
        }
      }

      return _taskGoalConnectorRepository.addConnection(
        targetGoalId,
        dto.taskId,
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to add task to goal';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
