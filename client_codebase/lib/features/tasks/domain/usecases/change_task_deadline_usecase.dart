import 'package:injectable/injectable.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope/features/tasks/domain/usecases/dto/change_task_deadline_dto.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class ChangeTaskDeadlineUsecase
    implements UseCase<void, ChangeTaskDeadlineDto> {
  ChangeTaskDeadlineUsecase(
    this._taskRepository,
    this._timePeriodRepository,
    this._unitOfWork,
  );
  final TaskRepository _taskRepository;
  final TimePeriodRepository _timePeriodRepository;
  final UnitOfWork _unitOfWork;

  @override
  Future<Result<void>> call(ChangeTaskDeadlineDto dto) async {
    LoggerService.logDebug(
      'ChangeTaskDeadlineUsecase: changing deadline taskId=${dto.task.id} '
      'timePeriod=${dto.task.timePeriod.timePeriodType.name}',
    );
    try {
      return await _unitOfWork.transaction(() async {
        final timePeriodResult = await _timePeriodRepository
            .handleTimePeriodInitialization(
              timePeriodType: dto.task.timePeriod.timePeriodType,
              timePeriodValue: dto.newTimePeriodValue,
            );

        if (timePeriodResult is Failure) {
          throw Exception('Failed to initialize new time period');
        }

        final newTimePeriod = timePeriodResult.getValue()!;

        final result = await _taskRepository.updateTimePeriodWithSubtasks(
          dto.task,
          newTimePeriod,
        );

        if (result is Failure) {
          throw Exception('Failed to update task deadline');
        }

        return result;
      });
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to change task deadline';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
