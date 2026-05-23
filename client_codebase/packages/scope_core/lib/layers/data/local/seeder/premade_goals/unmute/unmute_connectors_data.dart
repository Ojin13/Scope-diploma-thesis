import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/unmute/unmute_ids.dart';

class UnmuteConnectorsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  // Habit ↔ Goal Junctions
  static List<PremadeGoalHabitConnectorsTableData> habitConnectors = [
    // "Write in a journal" → Week 1
    PremadeGoalHabitConnectorsTableData(
      id: UnmuteIds.connectorW1Journal,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: UnmuteIds.w1,
      premadeHabitId: UnmuteIds.habitJournal,
    ),
    // "Compliment someone genuinely" → Week 1 Day 4
    PremadeGoalHabitConnectorsTableData(
      id: UnmuteIds.connectorW1d4Compliment,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: UnmuteIds.w1d4,
      premadeHabitId: UnmuteIds.habitCompliment,
    ),
    // "Have a meaningful conversation" → Week 2
    PremadeGoalHabitConnectorsTableData(
      id: UnmuteIds.connectorW2Conversation,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeGoalId: UnmuteIds.w2,
      premadeHabitId: UnmuteIds.habitMeaningfulConversation,
    ),
  ];
}
