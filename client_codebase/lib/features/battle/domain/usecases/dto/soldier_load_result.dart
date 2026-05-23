import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';

class SoldierLoadResult {
  const SoldierLoadResult({
    required this.battleUnits,
    required this.completionLogs,
  });

  final List<BattleUnit> battleUnits;
  final List<HabitCompletionLog> completionLogs;
}
