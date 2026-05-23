import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/dopamine_detox/dopamine_detox_ids.dart';

class DopamineDetoxConnectorsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  // Habit ↔ Goal Junctions
  static List<PremadeGoalHabitConnectorsTableData> habitConnectors = [
    // "Do a digital detox" → Week 1
    PremadeGoalHabitConnectorsTableData(
      id: DopamineDetoxIds.connectorW1DigitalDetox,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: DopamineDetoxIds.w1,
      premadeHabitId: DopamineDetoxIds.habitDigitalDetox,
    ),
    // "Embrace boredom" → Week 1 Day 4 (staggered introduction)
    PremadeGoalHabitConnectorsTableData(
      id: DopamineDetoxIds.connectorW1d4EmbraceBoredom,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: DopamineDetoxIds.w1d4,
      premadeHabitId: DopamineDetoxIds.habitEmbraceBoredom,
    ),
    // "Read a book" → Week 2
    PremadeGoalHabitConnectorsTableData(
      id: DopamineDetoxIds.connectorW2ReadBook,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: DopamineDetoxIds.w2,
      premadeHabitId: DopamineDetoxIds.habitReadBook,
    ),
    // "Meditate" → Week 3
    PremadeGoalHabitConnectorsTableData(
      id: DopamineDetoxIds.connectorW3Meditate,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: DopamineDetoxIds.w3,
      premadeHabitId: DopamineDetoxIds.habitMeditate,
    ),
  ];
}
