import 'package:injectable/injectable.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_modification_dto.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class UpdateTaskUsecase implements UseCase<void, TaskModificationDto> {
  UpdateTaskUsecase(
    this._taskRepository,
    this._timePeriodRepository,
    this._unitOfWork,
  );
  final TaskRepository _taskRepository;
  final TimePeriodRepository _timePeriodRepository;
  final UnitOfWork _unitOfWork;

  @override
  Future<Result<void>> call(TaskModificationDto dto) async {
    LoggerService.logDebug(
      'UpdateTaskUsecase: updating task taskId=${dto.originalTask.id} '
      'newPriority=${dto.priority?.name} newDifficulty=${dto.difficulty} '
      'newTimePeriod=${dto.timePeriodType?.name} '
      'newParentId=${dto.parentTask?.id}',
    );
    try {
      return await _unitOfWork.transaction(() async {
        // Check if we need to handle time period update

        var newTimePeriod = dto.originalTask.timePeriod;

        if (dto.timePeriodValue != null && dto.timePeriodType != null) {
          final updatedTimePeriod = await _timePeriodRepository
              .handleTimePeriodInitialization(
                timePeriodType: dto.timePeriodType!,
                timePeriodValue: dto.timePeriodValue!,
              );

          if (updatedTimePeriod is Failure) {
            throw Exception('Failed to init time period for the task');
          }

          newTimePeriod = updatedTimePeriod.getValue()!;
        }

        final updatedTask = dto.originalTask.copyWith(
          name: dto.name ?? dto.originalTask.name,
          description: dto.description ?? dto.originalTask.description,
          priority: dto.priority ?? dto.originalTask.priority,
          difficulty: dto.difficulty ?? dto.originalTask.difficulty,
          parentTask: dto.parentTask ?? dto.originalTask.parentTask,
          subTasks: dto.subTasks ?? dto.originalTask.subTasks,
          timePeriod: newTimePeriod,
        );

        final result = await _taskRepository.update(updatedTask);
        if (result is Failure) {
          // Trigger a rollback by throwing an exception
          throw Exception('Failed to update task');
        }

        return result;
      });
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update task';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
