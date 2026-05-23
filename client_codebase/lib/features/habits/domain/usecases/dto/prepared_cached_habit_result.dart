import 'package:scope/features/habits/domain/models/habit_unit.dart';

class PreparedCachedHabitResult {
  const PreparedCachedHabitResult({
    required this.localUnit,
    required this.premadeHabitId,
  });

  // new local clone for custom units, the existing global one for global units
  final HabitUnit localUnit;

  final String premadeHabitId;
}
