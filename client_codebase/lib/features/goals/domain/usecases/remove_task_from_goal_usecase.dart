import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart';
import 'package:scope/features/goals/domain/usecases/dto/link_task_to_goal_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class RemoveTaskFromGoalUsecase implements UseCase<void, LinkTaskToGoalDto> {
  RemoveTaskFromGoalUsecase(this._taskGoalConnectorRepository);
  final TaskGoalConnectorRepository _taskGoalConnectorRepository;

  @override
  Future<Result<void>> call(LinkTaskToGoalDto dto) async {
    LoggerService.logDebug(
      'RemoveTaskFromGoalUsecase: removing task=${dto.taskId} '
      'from goal=${dto.goalId}',
    );
    try {
      return _taskGoalConnectorRepository.removeConnection(
        dto.goalId,
        dto.taskId,
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to remove task from goal';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
