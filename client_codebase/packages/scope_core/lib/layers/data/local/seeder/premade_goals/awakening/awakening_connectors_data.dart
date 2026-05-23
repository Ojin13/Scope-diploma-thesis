import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/awakening/awakening_ids.dart';

class AwakeningConnectorsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  // Habit ↔ Goal Junctions
  static List<PremadeGoalHabitConnectorsTableData> habitConnectors = [
    // "Write in a journal" → Week 1
    PremadeGoalHabitConnectorsTableData(
      id: AwakeningIds.connectorW1Journal,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: AwakeningIds.w1,
      premadeHabitId: AwakeningIds.habitJournal,
    ),
    // "Drink enough water" → Week 1 Day 2 (staggered introduction)
    PremadeGoalHabitConnectorsTableData(
      id: AwakeningIds.connectorW1d2Water,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: AwakeningIds.w1d2,
      premadeHabitId: AwakeningIds.habitDrinkWater,
    ),
    // "Do a stretching routine" → Week 2
    PremadeGoalHabitConnectorsTableData(
      id: AwakeningIds.connectorW2Stretching,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: AwakeningIds.w2,
      premadeHabitId: AwakeningIds.habitStretching,
    ),
  ];
}
