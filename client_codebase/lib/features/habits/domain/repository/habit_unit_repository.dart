import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope_core/scope_core.dart';

abstract class HabitUnitRepository extends BaseRepository<HabitUnit> {
  // soft delete that keeps history but hides the unit from selectors
  Future<Result<HabitUnit>> archive(String id);

  Future<Result<HabitUnit>> unarchive(String id);

  // use this when you need to persist nulls, update skips them
  @override
  Future<Result<HabitUnit>> updateWithNulls(HabitUnit item);
}
