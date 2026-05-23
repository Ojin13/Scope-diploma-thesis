import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/arena/domain/models/arena_fight.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';

enum AchievementTriggerType {
  statsChanged,
  habitDataChanged,
  goalDataChanged,
  journalDataChanged,
  soldierDataChanged,
  equipmentDataChanged,
  battleCompleted,
  soldierPhaseCompleted,
  arenaFightCompleted,
  dungeonFightDataChanged,
  arenaFightDataChanged,
  questDataChanged,
  taskDataChanged,
  projectDataChanged,
}

sealed class AchievementTrigger {
  const AchievementTrigger();

  const factory AchievementTrigger.statsChanged(RealLifeStats stats) =
      StatsChangedTrigger;

  const factory AchievementTrigger.habitDataChanged(List<Habit> habits) =
      HabitDataChangedTrigger;

  const factory AchievementTrigger.goalDataChanged(List<Goal> goals) =
      GoalDataChangedTrigger;

  const factory AchievementTrigger.journalDataChanged(
    List<JournalEntry> entries,
  ) = JournalDataChangedTrigger;

  const factory AchievementTrigger.soldierDataChanged(
    List<Soldier> soldiers,
  ) = SoldierDataChangedTrigger;

  const factory AchievementTrigger.equipmentDataChanged(
    List<EquippedItem> equippedItems,
  ) = EquipmentDataChangedTrigger;

  const factory AchievementTrigger.battleCompleted({
    required bool isVictory,
    required List<BattleEvent> events,
    required int initialPlayerUnitCount,
    required bool hasBossPhase,
    String? avatarUnitId,
  }) = BattleCompletedTrigger;

  const factory AchievementTrigger.soldierPhaseCompleted({
    required bool isVictory,
    required int survivingSoldierCount,
    required int initialSoldierCount,
    required double lowestSurvivorHpPercent,
  }) = SoldierPhaseCompletedTrigger;

  const factory AchievementTrigger.arenaFightCompleted({
    required bool isVictory,
    required int playerLevel,
    required int opponentLevel,
  }) = ArenaFightCompletedTrigger;

  const factory AchievementTrigger.dungeonFightDataChanged(
    List<DungeonFight> dungeonFights,
  ) = DungeonFightDataChangedTrigger;

  const factory AchievementTrigger.arenaFightDataChanged(
    List<ArenaFight> arenaFights,
  ) = ArenaFightDataChangedTrigger;

  const factory AchievementTrigger.questDataChanged(
    List<AdventureQuest> quests,
  ) = QuestDataChangedTrigger;

  const factory AchievementTrigger.taskDataChanged(
    List<Task> tasks,
  ) = TaskDataChangedTrigger;

  const factory AchievementTrigger.projectDataChanged(
    List<Project> projects,
  ) = ProjectDataChangedTrigger;

  AchievementTriggerType get type;
}

final class StatsChangedTrigger extends AchievementTrigger {
  const StatsChangedTrigger(this.stats);

  final RealLifeStats stats;

  @override
  AchievementTriggerType get type => AchievementTriggerType.statsChanged;
}

final class HabitDataChangedTrigger extends AchievementTrigger {
  const HabitDataChangedTrigger(this.habits);

  final List<Habit> habits;

  @override
  AchievementTriggerType get type => AchievementTriggerType.habitDataChanged;
}

final class GoalDataChangedTrigger extends AchievementTrigger {
  const GoalDataChangedTrigger(this.goals);

  final List<Goal> goals;

  @override
  AchievementTriggerType get type => AchievementTriggerType.goalDataChanged;
}

final class JournalDataChangedTrigger extends AchievementTrigger {
  const JournalDataChangedTrigger(this.entries);

  final List<JournalEntry> entries;

  @override
  AchievementTriggerType get type => AchievementTriggerType.journalDataChanged;
}

final class SoldierDataChangedTrigger extends AchievementTrigger {
  const SoldierDataChangedTrigger(this.soldiers);

  final List<Soldier> soldiers;

  @override
  AchievementTriggerType get type => AchievementTriggerType.soldierDataChanged;
}

final class EquipmentDataChangedTrigger extends AchievementTrigger {
  const EquipmentDataChangedTrigger(this.equippedItems);

  final List<EquippedItem> equippedItems;

  @override
  AchievementTriggerType get type =>
      AchievementTriggerType.equipmentDataChanged;
}

final class BattleCompletedTrigger extends AchievementTrigger {
  const BattleCompletedTrigger({
    required this.isVictory,
    required this.events,
    required this.initialPlayerUnitCount,
    required this.hasBossPhase,
    this.avatarUnitId,
  });

  final bool isVictory;
  final List<BattleEvent> events;
  final int initialPlayerUnitCount;
  final bool hasBossPhase;

  // non-null during boss phase, lets us tell avatar attacks from soldier ones
  final String? avatarUnitId;

  @override
  AchievementTriggerType get type => AchievementTriggerType.battleCompleted;
}

final class SoldierPhaseCompletedTrigger extends AchievementTrigger {
  const SoldierPhaseCompletedTrigger({
    required this.isVictory,
    required this.survivingSoldierCount,
    required this.initialSoldierCount,
    required this.lowestSurvivorHpPercent,
  });

  final bool isVictory;
  final int survivingSoldierCount;
  final int initialSoldierCount;

  // 0.0 to 1.0
  final double lowestSurvivorHpPercent;

  @override
  AchievementTriggerType get type =>
      AchievementTriggerType.soldierPhaseCompleted;
}

final class ArenaFightCompletedTrigger extends AchievementTrigger {
  const ArenaFightCompletedTrigger({
    required this.isVictory,
    required this.playerLevel,
    required this.opponentLevel,
  });

  final bool isVictory;
  final int playerLevel;
  final int opponentLevel;

  @override
  AchievementTriggerType get type => AchievementTriggerType.arenaFightCompleted;
}

final class DungeonFightDataChangedTrigger extends AchievementTrigger {
  const DungeonFightDataChangedTrigger(this.dungeonFights);

  final List<DungeonFight> dungeonFights;

  @override
  AchievementTriggerType get type =>
      AchievementTriggerType.dungeonFightDataChanged;
}

final class ArenaFightDataChangedTrigger extends AchievementTrigger {
  const ArenaFightDataChangedTrigger(this.arenaFights);

  final List<ArenaFight> arenaFights;

  @override
  AchievementTriggerType get type =>
      AchievementTriggerType.arenaFightDataChanged;
}

final class QuestDataChangedTrigger extends AchievementTrigger {
  const QuestDataChangedTrigger(this.quests);

  final List<AdventureQuest> quests;

  @override
  AchievementTriggerType get type => AchievementTriggerType.questDataChanged;
}

final class TaskDataChangedTrigger extends AchievementTrigger {
  const TaskDataChangedTrigger(this.tasks);

  final List<Task> tasks;

  @override
  AchievementTriggerType get type => AchievementTriggerType.taskDataChanged;
}

final class ProjectDataChangedTrigger extends AchievementTrigger {
  const ProjectDataChangedTrigger(this.projects);

  final List<Project> projects;

  @override
  AchievementTriggerType get type => AchievementTriggerType.projectDataChanged;
}

// stateless, pure evaluator, returns true if the achievement should unlock
abstract class AchievementChecker {
  String get definitionId;

  AchievementTriggerType get triggerType;

  bool evaluate(AchievementTrigger trigger);
}
