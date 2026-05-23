import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart';
import 'package:scope/features/projects/domain/repository/project_repository.dart';
import 'package:scope/features/projects/domain/usecases/dto/delete_project_dto.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class DeleteProjectUsecase implements UseCase<void, DeleteProjectDto> {
  DeleteProjectUsecase(
    this._projectRepository,
    this._taskRepository,
    this._taskGoalConnectorRepository,
    this._unitOfWork,
  );
  final ProjectRepository _projectRepository;
  final TaskRepository _taskRepository;
  final TaskGoalConnectorRepository _taskGoalConnectorRepository;
  final UnitOfWork _unitOfWork;

  @override
  Future<Result<void>> call(DeleteProjectDto dto) async {
    LoggerService.logDebug(
      'DeleteProjectUsecase: deleting project projectId=${dto.project.id} '
      'deletionMode=${dto.deletionMode.name}',
    );
    try {
      return await _unitOfWork.transaction(() async {
        final projectId = dto.project.id;

        if (dto.deletionMode == ProjectDeletionMode.moveToPersonal) {
          final taskResult = await _taskRepository.clearProjectIdForProject(
            projectId,
          );
          if (taskResult is Failure) {
            throw Exception('Failed to move tasks to Personal project');
          }
        } else {
          final taskIdsResult = await _taskRepository.getTaskIdsByProjectId(
            projectId,
          );
          if (taskIdsResult is Failure) {
            throw Exception('Failed to get task IDs for project');
          }
          final topLevelTaskIds =
              (taskIdsResult as Success<List<String>>).value;

          if (topLevelTaskIds.isNotEmpty) {
            // subtasks can have projectId null, so collect them via parent links
            final descendantResult = await _taskRepository.getAllDescendantIds(
              topLevelTaskIds,
            );
            if (descendantResult is Failure) {
              throw Exception('Failed to get descendant task IDs');
            }
            final descendantIds =
                (descendantResult as Success<List<String>>).value;
            final allTaskIds = [...topLevelTaskIds, ...descendantIds];

            final connectorResult = await _taskGoalConnectorRepository
                .removeAllByTaskIds(allTaskIds);
            if (connectorResult is Failure) {
              throw Exception(
                'Failed to remove task-goal connections for project tasks',
              );
            }

            final taskResult = await _taskRepository.deleteByIdsWithSubtasks(
              topLevelTaskIds,
            );
            if (taskResult is Failure) {
              throw Exception('Failed to delete tasks in project');
            }
          }
        }

        final deleteResult = await _projectRepository.delete(projectId);
        if (deleteResult is Failure) {
          throw Exception('Failed to delete project');
        }

        return const Success(null);
      });
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete project';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
