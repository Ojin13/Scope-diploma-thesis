import 'package:injectable/injectable.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/achievements/domain/checkers/all_demon_categories_checker.dart';
import 'package:scope/features/achievements/domain/checkers/all_equipment_slots_checker.dart';
import 'package:scope/features/achievements/domain/checkers/all_habit_categories_checker.dart';
import 'package:scope/features/achievements/domain/checkers/arena_champion_checker.dart';
import 'package:scope/features/achievements/domain/checkers/comeback_kid_checker.dart';
import 'package:scope/features/achievements/domain/checkers/dear_diary_checker.dart';
import 'package:scope/features/achievements/domain/checkers/decade_goal_checker.dart';
import 'package:scope/features/achievements/domain/checkers/demon_slayer_checker.dart';
import 'package:scope/features/achievements/domain/checkers/full_rarity_loadout_checker.dart';
import 'package:scope/features/achievements/domain/checkers/habit_streak_checker.dart';
import 'package:scope/features/achievements/domain/checkers/humanitys_strongest_checker.dart';
import 'package:scope/features/achievements/domain/checkers/max_all_stats_checker.dart';
import 'package:scope/features/achievements/domain/checkers/nuke_checker.dart';
import 'package:scope/features/achievements/domain/checkers/quest_addict_checker.dart';
import 'package:scope/features/achievements/domain/checkers/taskmaster_checker.dart';
import 'package:scope/features/achievements/domain/checkers/underdog_checker.dart';
import 'package:scope/features/achievements/domain/checkers/zero_all_stats_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';

// module wrapper so injectable can register List<AchievementChecker>
@module
abstract class AchievementCheckerModule {
  @injectable
  List<AchievementChecker> get achievementCheckers => [
    MaxAllStatsChecker(),
    ZeroAllStatsChecker(),

    DemonSlayerChecker(),
    AllHabitCategoriesChecker(),
    AllDemonCategoriesChecker(),
    HabitStreakChecker(
      definitionId: DefaultDbData.achievementHabitStreak7Id,
      requiredStreak: 7,
    ),
    HabitStreakChecker(
      definitionId: DefaultDbData.achievementHabitStreak14Id,
      requiredStreak: 14,
    ),
    HabitStreakChecker(
      definitionId: DefaultDbData.achievementHabitStreak31Id,
      requiredStreak: 31,
    ),
    HabitStreakChecker(
      definitionId: DefaultDbData.achievementHabitStreak100Id,
      requiredStreak: 100,
    ),
    HabitStreakChecker(
      definitionId: DefaultDbData.achievementHabitStreak365Id,
      requiredStreak: 365,
    ),

    DecadeGoalChecker(),
    ComebackKidChecker(),
    HumanitysStrongestChecker(),
    NukeChecker(),
    ArenaChampionChecker(
      definitionId: DefaultDbData.achievementArenaChampion50Id,
      requiredWins: 50,
    ),
    ArenaChampionChecker(
      definitionId: DefaultDbData.achievementArenaChampion100Id,
      requiredWins: 100,
    ),
    UnderdogChecker(),

    QuestAddictChecker(
      definitionId: DefaultDbData.achievementQuestAddict50Id,
      requiredCompletions: 50,
    ),
    QuestAddictChecker(
      definitionId: DefaultDbData.achievementQuestAddict100Id,
      requiredCompletions: 100,
    ),

    TaskmasterChecker(
      definitionId: DefaultDbData.achievementTaskmasterId,
      requiredCompletions: 100,
    ),
    TaskmasterChecker(
      definitionId: DefaultDbData.achievementTaskmaster1000Id,
      requiredCompletions: 1000,
    ),

    DearDiaryChecker(
      definitionId: DefaultDbData.achievementDearDiary30Id,
      requiredEntries: 30,
    ),
    DearDiaryChecker(
      definitionId: DefaultDbData.achievementDearDiary100Id,
      requiredEntries: 100,
    ),

    AllEquipmentSlotsChecker(),
    FullRarityLoadoutChecker(
      definitionId: DefaultDbData.achievementFullRareLoadoutId,
      requiredRarity: ItemRarity.rare,
    ),
    FullRarityLoadoutChecker(
      definitionId: DefaultDbData.achievementFullEpicLoadoutId,
      requiredRarity: ItemRarity.epic,
    ),
    FullRarityLoadoutChecker(
      definitionId: DefaultDbData.achievementFullLegendaryLoadoutId,
      requiredRarity: ItemRarity.legendary,
    ),
  ];
}
