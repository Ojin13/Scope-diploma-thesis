import 'package:scope/features/goals/domain/models/task_goal_connection.dart';
import 'package:scope_core/scope_core.dart';

abstract class TaskGoalConnectorRepository {
  Result<Stream<List<TaskGoalConnection>>> getStream();
  Future<Result<void>> addConnection(String goalId, String taskId);
  Future<Result<void>> removeConnection(String goalId, String taskId);
  Future<Result<void>> removeAllByTaskId(
    String taskId, {
    String? operationId,
  });
  Future<Result<void>> removeAllByGoalId(String goalId);
  Future<Result<void>> removeAllByGoalIds(List<String> goalIds);
  Future<Result<void>> removeAllByTaskIds(
    List<String> taskIds, {
    String? operationId,
  });
  Future<Result<void>> restoreByOperationId(String operationId);
}
