import 'package:scope/features/goals/domain/models/goal_habit_connection.dart';
import 'package:scope_core/scope_core.dart';

abstract class GoalHabitConnectorRepository {
  Result<Stream<List<GoalHabitConnection>>> getStream();
  Future<Result<void>> addConnection(String goalId, String habitId);
  Future<Result<void>> removeConnection(String goalId, String habitId);
  Future<Result<void>> removeAllByGoalId(String goalId);
  Future<Result<void>> removeAllByGoalIds(List<String> goalIds);
  Future<Result<void>> removeAllByHabitId(String habitId);
}
