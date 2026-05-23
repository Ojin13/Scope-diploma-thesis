import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/scope_core.dart';

abstract class TaskRepository extends BaseRepository<Task> {
  Result<Stream<List<Task>>> getHydratedStream();

  // returns the count of tasks that flipped from incomplete to complete,
  // so callers can grant rewards per newly completed task.
  Future<Result<int>> completeAllSubTasks(Task parentTask);
  Future<Result<void>> deleteWithSubtasks(Task task, {String? operationId});
  Future<Result<void>> unlinkSubtasks(Task task);
  Future<Result<void>> updateTimePeriodWithSubtasks(
    Task task,
    TimePeriod newTimePeriod,
  );
  Future<Result<void>> unlinkParentTask(Task task);
  Future<Result<void>> restoreWithSubtasks(
    Task task, {
    String? parentOperationId,
  });

  Future<Result<int>> clearProjectIdForProject(String projectId);

  // detaches tasks from a deleted template so they survive as regular custom tasks.
  Future<Result<int>> clearPremadeTaskIdForTasks(List<String> taskIds);

  Future<Result<List<String>>> getTaskIdsByProjectId(String projectId);

  Future<Result<List<String>>> getAllDescendantIds(List<String> parentIds);

  Future<Result<int>> deleteAllInProject(String projectId);

  Future<Result<void>> deleteByIdsWithSubtasks(List<String> taskIds);
}
