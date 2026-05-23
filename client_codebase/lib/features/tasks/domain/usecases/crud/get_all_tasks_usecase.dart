import 'package:injectable/injectable.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetAllTasksUsecase implements UseCase<Stream<List<Task>>, NoParams> {
  GetAllTasksUsecase(this._taskRepository);
  final TaskRepository _taskRepository;

  @override
  Future<Result<Stream<List<Task>>>> call(_) async {
    try {
      return _taskRepository.getHydratedStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch tasks';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
