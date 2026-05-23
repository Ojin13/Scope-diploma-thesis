import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart';
import 'package:scope/features/projects/domain/repository/project_repository.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_creation_dto.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class CreateTaskUsecase implements UseCase<void, TaskCreationDto> {
  CreateTaskUsecase(
    this._taskRepository,
    this._timePeriodRepository,
    this._taskGoalConnectorRepository,
    this._projectRepository,
    this._unitOfWork,
    this._analyticsService,
    this._completeChecklistItemUseCase,
  );
  final TaskRepository _taskRepository;
  final TimePeriodRepository _timePeriodRepository;
  final TaskGoalConnectorRepository _taskGoalConnectorRepository;
  final ProjectRepository _projectRepository;
  final UnitOfWork _unitOfWork;
  final AnalyticsService _analyticsService;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;

  @override
  Future<Result<void>> call(TaskCreationDto dto) async {
    LoggerService.logDebug(
      'CreateTaskUsecase: creating task '
      'timePeriod=${dto.timePeriodType.name} '
      'priority=${dto.priority?.name} difficulty=${dto.difficulty} '
      'linkedToProject=${dto.projectId != null} '
      'linkedToGoal=${dto.goalId != null} '
      'parentTaskId=${dto.parentTask?.id}',
    );
    try {
      final result = await _unitOfWork.transaction(() async {
        final taskId = createUuid();

        // Normalize the date based on time period type to match task list filtering
        final normalizedDate = dto.timePeriodValue.getStartOfTimePeriod(
          dto.timePeriodType,
        );

        // Handle time period creation
        final taskTimePeriod = await _timePeriodRepository
            .handleTimePeriodInitialization(
              timePeriodType: dto.timePeriodType,
              timePeriodValue: normalizedDate,
            );

        if (taskTimePeriod is Failure) {
          throw Exception('Failed to init time period for the task');
        }

        // Fetch project if projectId is provided
        final project = dto.projectId != null
            ? (await _projectRepository.getById(dto.projectId!)).getValue()
            : null;

        final newTask = Task(
          id: taskId,
          name: dto.name,
          description: dto.description,
          priority: dto.priority,
          difficulty: dto.difficulty,
          parentTask: dto.parentTask,
          subTasks: dto.subTasks ?? [],
          timePeriod: taskTimePeriod.getValue()!,
          project: project,
          isCompleted: false,
          isDeleted: false,
          sortOrder: Task.customTaskSortOrder,
        );

        final result = await _taskRepository.create(newTask);

        if (result is Failure) {
          // Trigger a rollback by throwing an exception
          throw Exception('Failed to create task');
        }

        // Link task to goal if goalId is provided
        if (dto.goalId != null) {
          final linkResult = await _taskGoalConnectorRepository.addConnection(
            dto.goalId!,
            taskId,
          );
          if (linkResult is Failure) {
            throw Exception('Failed to link task to goal');
          }
        }

        // Log analytics event for task creation
        unawaited(
          _analyticsService.logEvent(
            AnalyticsEvent.taskCreated(
              linkedToProject: dto.projectId != null,
              linkedToGoal: dto.goalId != null,
            ),
          ),
        );

        return result;
      });

      // Fire-and-forget checklist completion (outside transaction)
      unawaited(
        _completeChecklistItemUseCase(ChecklistItemType.createFirstTask),
      );

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create task';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
