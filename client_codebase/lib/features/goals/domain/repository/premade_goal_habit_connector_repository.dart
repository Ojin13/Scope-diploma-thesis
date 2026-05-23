import 'package:scope/features/goals/domain/models/premade_goal_habit_connection.dart';
import 'package:scope_core/scope_core.dart';

// kept as an interface so tests can mock it cleanly
// ignore: one_member_abstracts
abstract class PremadeGoalHabitConnectorRepository {
  Result<Stream<List<PremadeGoalHabitConnection>>> getStream();
}
