import 'package:injectable/injectable.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope/features/tasks/domain/usecases/dto/change_parent_task_dto.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class ChangeParentTaskUsecase implements UseCase<void, ChangeParentTaskDto> {
  ChangeParentTaskUsecase(this._taskRepository, this._unitOfWork);
  final TaskRepository _taskRepository;
  final UnitOfWork _unitOfWork;

  @override
  Future<Result<void>> call(ChangeParentTaskDto dto) async {
    LoggerService.logDebug(
      'ChangeParentTaskUsecase: changing parent taskId=${dto.task.id} '
      'newParentId=${dto.newParentTask?.id}',
    );
    try {
      if (dto.newParentTask != null &&
          !dto.task.canHaveAsParent(dto.newParentTask!)) {
        return const Failure('Invalid parent task selection');
      }

      return await _unitOfWork.transaction(() async {
        final updatedTask = dto.task.copyWith(parentTask: dto.newParentTask);

        final result = dto.newParentTask == null
            ? await _taskRepository.unlinkParentTask(updatedTask)
            : await _taskRepository.update(updatedTask);

        if (result is Failure) {
          throw Exception('Failed to update parent task');
        }

        return result;
      });
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to change parent task';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
