import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_completion_dto.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class TriggerTaskCompletionUsecase implements UseCase<void, TaskCompletionDto> {
  TriggerTaskCompletionUsecase(
    this._taskRepository,
    this._unitOfWork,
    this._analyticsService,
    this._userRepository,
    this._userEventQueuer,
  );

  final TaskRepository _taskRepository;
  final UnitOfWork _unitOfWork;
  final AnalyticsService _analyticsService;
  final UserRepository _userRepository;
  final UserEventQueuer _userEventQueuer;

  @override
  Future<Result<void>> call(TaskCompletionDto dto) async {
    LoggerService.logDebug(
      'TriggerTaskCompletionUsecase: toggling completion '
      'taskId=${dto.originalTask.id} isCompleted=${dto.isCompleted} '
      'completeSubtasks=${dto.completeSubtasks} '
      'subtaskCount=${dto.originalTask.subTasks.length}',
    );
    try {
      Result<void> completionResult;
      var silverDelta = 0;

      // If completing with subtasks, use a transaction for atomicity
      if (dto.completeSubtasks && dto.isCompleted) {
        silverDelta = await _unitOfWork.transaction<int>(() async {
          final result = await _taskRepository.completeAllSubTasks(
            dto.originalTask,
          );

          switch (result) {
            case Success(:final value):
              return value;
            case Failure():
              throw Exception('Failed to complete task with subtasks');
          }
        });
        completionResult = const Success<void>(null);
      } else {
        // Single task - no transaction needed
        final updatedTask = dto.originalTask.copyWith(
          isCompleted: dto.isCompleted,
        );

        completionResult = await _taskRepository.update(updatedTask);
        silverDelta = dto.isCompleted ? 1 : -1;
      }

      if (completionResult is Failure) {
        return completionResult;
      }

      // Grant or revoke silver based on how many tasks actually transitioned
      if (silverDelta != 0) {
        await _userRepository.grantSilver(silverDelta);
        await _userEventQueuer.queueGrantRewardEvent(
          goldAmount: 0,
          expAmount: 0,
          silverAmount: silverDelta,
          reason: RewardReason.taskCompletion,
        );
      }

      // Log analytics events for task completion
      if (dto.isCompleted) {
        unawaited(
          _analyticsService.logEvent(
            AnalyticsEvent.taskCompleted(
              hadSubtasks: dto.originalTask.subTasks.isNotEmpty,
              linkedToGoal: dto.originalTask.linkedGoal != null,
            ),
          ),
        );
      }

      return completionResult;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to complete task';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
