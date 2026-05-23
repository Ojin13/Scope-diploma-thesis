import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/guided_journals/default_general_purpose_journals_data.dart';
import 'package:scope_core/layers/data/local/seeder/guided_journals/default_goal_retrospection_journals_data.dart';
import 'package:scope_core/layers/data/local/seeder/guided_journals/default_planning_journals_data.dart';
import 'package:scope_core/layers/data/local/seeder/guided_journals/default_retrospection_journals_data.dart';
import 'package:scope_core/layers/data/local/seeder/monsters/default_premade_monsters_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/awakening/awakening_connectors_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/awakening/awakening_dungeons_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/awakening/awakening_goals_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/awakening/awakening_infocards_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/awakening/awakening_journals_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/awakening/awakening_tasks_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/dopamine_detox/dopamine_detox_connectors_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/dopamine_detox/dopamine_detox_dungeons_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/dopamine_detox/dopamine_detox_goals_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/dopamine_detox/dopamine_detox_infocards_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/dopamine_detox/dopamine_detox_journals_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/dopamine_detox/dopamine_detox_tasks_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/unmute/unmute_connectors_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/unmute/unmute_dungeons_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/unmute/unmute_goals_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/unmute/unmute_infocards_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/unmute/unmute_journals_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/unmute/unmute_tasks_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_habits/default_habit_intervals_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_habits/default_habit_projections_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_habits/default_habit_units_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_habits/default_premade_habits_data.dart';

class DefaultDbData {
  // Achievement definition ids.

  // Stats
  static const String achievementMaxAllStatsId = 'max_all_stats';
  static const String achievementZeroAllStatsId = 'zero_all_stats';

  // Habits
  static const String achievementDemonSlayerId = 'demon_slayer';
  static const String achievementAllHabitCategoriesId = 'all_habit_categories';
  static const String achievementAllDemonCategoriesId = 'all_demon_categories';

  // Goals
  static const String achievementDecadeGoalId = 'decade_goal';

  // Misc
  static const String achievementAllEquipmentSlotsId = 'all_equipment_slots';
  static const String achievementFullRareLoadoutId = 'full_rare_loadout';
  static const String achievementFullEpicLoadoutId = 'full_epic_loadout';
  static const String achievementFullLegendaryLoadoutId =
      'full_legendary_loadout';

  // Battle
  static const String achievementComebackKidId = 'comeback_kid';
  static const String achievementHumanitysStrongestId =
      'humanitys_strongest_soldier';
  static const String achievementNukeId = 'nuke';
  // Arena
  static const String achievementUnderdogId = 'underdog';

  // Tasks
  static const String achievementTaskmasterId = 'taskmaster';
  static const String achievementTaskmaster1000Id = 'taskmaster_1000';

  static const String achievementGroupTaskmaster = 'taskmaster';

  // Journal (tiered ids are further down).

  // Achievement group ids.

  static const String achievementGroupHabitStreak = 'habit_streak';
  static const String achievementGroupArenaChampion = 'arena_champion';
  static const String achievementGroupQuestAddict = 'quest_addict';
  static const String achievementGroupDearDiary = 'dear_diary';

  // Habit streak tiers.

  static const String achievementHabitStreak7Id = 'habit_streak_7';
  static const String achievementHabitStreak14Id = 'habit_streak_14';
  static const String achievementHabitStreak31Id = 'habit_streak_31';
  static const String achievementHabitStreak100Id = 'habit_streak_100';
  static const String achievementHabitStreak365Id = 'habit_streak_365';

  // Arena champion tiers.

  static const String achievementArenaChampion50Id = 'arena_champion_50';
  static const String achievementArenaChampion100Id = 'arena_champion_100';

  // Quest addict tiers.

  static const String achievementQuestAddict50Id = 'quest_addict_50';
  static const String achievementQuestAddict100Id = 'quest_addict_100';

  // Dear Diary tiers.

  static const String achievementDearDiary30Id = 'dear_diary_30';
  static const String achievementDearDiary100Id = 'dear_diary_100';

  // Interval ids.
  static const String intervalDaily1TimesAllWeekId =
      'interval_daily_1_times_all_week';
  static const String intervalDaily2TimesAllWeekId =
      'interval_daily_2_times_all_week';
  static const String intervalDaily1TimesWeekdaysId =
      'interval_daily_1_times_weekdays';
  static const String intervalWeekly1TimesAllWeekId =
      'interval_weekly_1_times_all_week';
  static const String intervalWeekly2TimesAllWeekId =
      'interval_weekly_2_times_all_week';
  static const String intervalWeekly3TimesAllWeekId =
      'interval_weekly_3_times_all_week';
  static const String intervalWeekly4TimesAllWeekId =
      'interval_weekly_4_times_all_week';
  static const String intervalMonthly1TimesId = 'interval_monthly_1_times';
  static const String intervalDaily5MinutesAllWeekId =
      'interval_daily_5_minutes_all_week';
  static const String intervalDaily10MinutesAllWeekId =
      'interval_daily_10_minutes_all_week';
  static const String intervalDaily15MinutesAllWeekId =
      'interval_daily_15_minutes_all_week';
  static const String intervalDaily20MinutesAllWeekId =
      'interval_daily_20_minutes_all_week';
  static const String intervalDaily30MinutesAllWeekId =
      'interval_daily_30_minutes_all_week';
  static const String intervalDaily60MinutesAllWeekId =
      'interval_daily_60_minutes_all_week';
  static const String intervalDaily90MinutesWeekdaysId =
      'interval_daily_90_minutes_weekdays';
  static const String intervalDaily2LitersAllWeekId =
      'interval_daily_2_liters_all_week';

  // Repetition units
  static const String unitTimesId = 'unit_times';

  // Time units
  static const String unitSecondId = 'unit_second';
  static const String unitMinuteId = 'unit_minute';
  static const String unitHourId = 'unit_hour';

  // Weight units
  static const String unitGramId = 'unit_gram';
  static const String unitKgId = 'unit_kg';

  // Volume units
  static const String unitMlId = 'unit_ml';
  static const String unitLiterId = 'unit_liter';

  // Distance units
  static const String unitCmId = 'unit_cm';
  static const String unitMeterId = 'unit_meter';
  static const String unitKmId = 'unit_km';

  static DateTime systemCreationDate = DateTime.fromMillisecondsSinceEpoch(0);

  static List<HabitUnitsTableData> defaultHabitUnits = [
    ...DefaultHabitUnitsData.habitUnits,
  ];

  static List<HabitIntervalsTableData> defaultHabitIntervals = [
    ...DefaultHabitIntervalsData.habitIntervals,
  ];

  static List<PremadeHabitsTableData> predefinedHabits = [
    ...DefaultPremadeHabitsData.predefinedHabits,
  ];

  static List<HabitCompletionProjectionsTableData> defaultHabitProjections = [
    ...DefaultHabitProjectionsData.habitProjections,
  ];

  static List<PremadeGoalsTableData> defaultPremadeGoals = [
    ...AwakeningGoalsData.goals,
    ...DopamineDetoxGoalsData.goals,
    ...UnmuteGoalsData.goals,
  ];

  static List<PremadeGoalHabitConnectorsTableData>
  defaultPremadeGoalHabitConnectors = [
    ...AwakeningConnectorsData.habitConnectors,
    ...DopamineDetoxConnectorsData.habitConnectors,
    ...UnmuteConnectorsData.habitConnectors,
  ];

  static List<PremadeDungeonRequiredHabitsTableData>
  defaultPremadeDungeonRequiredHabits = [
    ...AwakeningDungeonsData.requiredHabits,
    ...DopamineDetoxDungeonsData.requiredHabits,
    ...UnmuteDungeonsData.requiredHabits,
  ];

  static List<PremadeTasksTableData> defaultPremadeTasks = [
    ...AwakeningTasksData.tasks,
    ...DopamineDetoxTasksData.tasks,
    ...UnmuteTasksData.tasks,
  ];

  // Retrospection journal id pools used for weekly and monthly rotation.

  // General weekly retrospection question set ids.
  static const List<String> weeklyRetrospectionIds = [
    'qs_weekly_retrospection',
    'qs_weekly_retrospection_patterns',
    'qs_weekly_retrospection_emotional',
    'qs_weekly_retrospection_relationships',
    'qs_weekly_retrospection_effectiveness',
  ];

  // General monthly retrospection question set ids.
  static const List<String> monthlyRetrospectionIds = [
    'qs_monthly_retrospection',
    'qs_monthly_retrospection_narrative',
    'qs_monthly_retrospection_needs',
  ];

  // Goal-specific weekly retrospection question set ids.
  static const List<String> weeklyGoalRetrospectionIds = [
    'qs_goal_weekly_progress',
    'qs_goal_weekly_obstacles',
    'qs_goal_weekly_momentum',
  ];

  // Goal-specific monthly retrospection question set ids.
  static const List<String> monthlyGoalRetrospectionIds = [
    'qs_goal_monthly_milestones',
    'qs_goal_monthly_strategy',
  ];

  static List<GuidedJournalQuestionSetsTableData>
  defaultGuidedJournalQuestionSets = [
    ...DefaultPlanningJournalsData.planningJournals,
    ...DefaultRetrospectionJournalsData.retrospectionJournals,
    ...DefaultGoalRetrospectionJournalsData.goalRetrospectionJournals,
    ...DefaultGeneralPurposeJournalsData.generalPurposeJournals,
    ...AwakeningJournalsData.questionSets,
    ...DopamineDetoxJournalsData.questionSets,
    ...UnmuteJournalsData.questionSets,
  ];

  static List<PremadeGoalGuidedJournalsTableData>
  defaultPremadeGoalGuidedJournals = [
    ...AwakeningJournalsData.journalConnectors,
    ...DopamineDetoxJournalsData.journalConnectors,
    ...UnmuteJournalsData.journalConnectors,
  ];

  static List<PremadeInfocardsTableData> defaultPremadeInfocards = [
    ...AwakeningInfocardsData.infocards,
    ...DopamineDetoxInfocardsData.infocards,
    ...UnmuteInfocardsData.infocards,
  ];

  // Premade monster ids.

  // Regular monsters.
  static const String monsterGoblinScoutId = 'monster_goblin_scout';
  static const String monsterSkeletonWarriorId = 'monster_skeleton_warrior';
  static const String monsterDarkMageId = 'monster_dark_mage';
  static const String monsterForestTrollId = 'monster_forest_troll';
  static const String monsterShadowBatId = 'monster_shadow_bat';
  static const String monsterSwampWitchId = 'monster_swamp_witch';
  static const String monsterVenomousSpiderId = 'monster_venomous_spider';

  // Boss monsters.
  static const String monsterStoneGolemId = 'monster_stone_golem';
  static const String monsterFireDrakeId = 'monster_fire_drake';
  static const String monsterLichId = 'monster_lich';

  static const String monsterGoblinGruntId = 'monster_goblin_grunt';
  static const String monsterSwampRatId = 'monster_swamp_rat';
  static const String monsterMushroomSporeId = 'monster_mushroom_spore';
  static const String monsterSkeletonArcherId = 'monster_skeleton_archer';
  static const String monsterImpId = 'monster_imp';
  static const String monsterCaveBeetleId = 'monster_cave_beetle';
  static const String monsterFeralWolfId = 'monster_feral_wolf';
  static const String monsterBogWitchId = 'monster_bog_witch';
  static const String monsterFireSpriteId = 'monster_fire_sprite';
  static const String monsterMossGolemId = 'monster_moss_golem';
  static const String monsterHarpyId = 'monster_harpy';
  static const String monsterOrcWarriorId = 'monster_orc_warrior';
  static const String monsterShadowWraithId = 'monster_shadow_wraith';
  static const String monsterDireBatId = 'monster_dire_bat';
  static const String monsterTunnelCrawlerId = 'monster_tunnel_crawler';
  static const String monsterCursedShamanId = 'monster_cursed_shaman';
  static const String monsterWyvernId = 'monster_wyvern';
  static const String monsterBoneRevenantId = 'monster_bone_revenant';
  static const String monsterNagaSorcererId = 'monster_naga_sorcerer';
  static const String monsterPlagueBearerId = 'monster_plague_bearer';
  static const String monsterOgreBruteId = 'monster_ogre_brute';
  static const String monsterGargoyleId = 'monster_gargoyle';
  static const String monsterNecromancerId = 'monster_necromancer';
  static const String monsterWarShamanId = 'monster_war_shaman';
  static const String monsterBasiliskId = 'monster_basilisk';
  static const String monsterIronGolemId = 'monster_iron_golem';
  static const String monsterPhoenixHatchlingId = 'monster_phoenix_hatchling';
  static const String monsterTrollBerserkerId = 'monster_troll_berserker';
  static const String monsterSpecterId = 'monster_specter';
  static const String monsterCyclopsId = 'monster_cyclops';
  static const String monsterElderWyrmId = 'monster_elder_wyrm';
  static const String monsterLichAcolyteId = 'monster_lich_acolyte';

  // More boss monsters.
  static const String monsterGoblinWarchiefId = 'monster_goblin_warchief';
  static const String monsterAncientBeetleId = 'monster_ancient_beetle';
  static const String monsterAlphaWolfId = 'monster_alpha_wolf';
  static const String monsterImpLordId = 'monster_imp_lord';
  static const String monsterHarpyQueenId = 'monster_harpy_queen';
  static const String monsterOrcWarlordId = 'monster_orc_warlord';
  static const String monsterWraithKingId = 'monster_wraith_king';
  static const String monsterNagaQueenId = 'monster_naga_queen';
  static const String monsterWyvernMatriarchId = 'monster_wyvern_matriarch';
  static const String monsterOgreChieftainId = 'monster_ogre_chieftain';
  static const String monsterIronColossusId = 'monster_iron_colossus';
  static const String monsterTrollKingId = 'monster_troll_king';
  static const String monsterSpecterLordId = 'monster_specter_lord';
  static const String monsterCyclopsElderId = 'monster_cyclops_elder';
  static const String monsterDragonLordId = 'monster_dragon_lord';

  static List<PremadeMonstersTableData> defaultPremadeMonsters = [
    ...DefaultPremadeMonstersData.premadeMonsters,
  ];

  static List<PremadeDungeonsTableData> defaultPremadeDungeons = [
    ...AwakeningDungeonsData.dungeons,
    ...DopamineDetoxDungeonsData.dungeons,
    ...UnmuteDungeonsData.dungeons,
  ];

  static List<PremadeDungeonEncountersTableData>
  defaultPremadeDungeonEncounters = [
    ...AwakeningDungeonsData.encounters,
    ...DopamineDetoxDungeonsData.encounters,
    ...UnmuteDungeonsData.encounters,
  ];

  static List<PremadeDungeonMonstersTableData> defaultPremadeDungeonMonsters = [
    ...AwakeningDungeonsData.dungeonMonsters,
    ...DopamineDetoxDungeonsData.dungeonMonsters,
    ...UnmuteDungeonsData.dungeonMonsters,
  ];
}
