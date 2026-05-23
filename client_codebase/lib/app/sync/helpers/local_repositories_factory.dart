import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/achievements/data/data_source_factories/user_achievement_source_factory.dart';
import 'package:scope/features/adventure_board/data/data_source_factories/adventure_quest_monster_source_factory.dart';
import 'package:scope/features/adventure_board/data/data_source_factories/adventure_quest_source_factory.dart';
import 'package:scope/features/arena/data/data_source_factories/arena_fight_source_factory.dart';
import 'package:scope/features/battle/data/data_source_factories/dungeon_fight_source_factory.dart';
import 'package:scope/features/checklist/data/data_source_factories/checklist_item_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/goal_habit_connector_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/goal_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/infocard_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_goal_guided_journal_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_goal_habit_connector_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_goal_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_infocard_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_task_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/task_goal_connector_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_completion_log_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_completion_projection_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_interval_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_unit_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/premade_habit_source_factory.dart';
import 'package:scope/features/inventory/data/data_source_factories/equipped_item_source_factory.dart';
import 'package:scope/features/inventory/data/data_source_factories/inventory_source_factory.dart';
import 'package:scope/features/inventory/data/data_source_factories/item_instance_source_factory.dart';
import 'package:scope/features/journal/data/data_source_factories/guided_journal_question_set_source_factory.dart';
import 'package:scope/features/journal/data/data_source_factories/journal_entry_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_encounter_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_monster_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_required_habit_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_monster_source_factory.dart';
import 'package:scope/features/projects/data/data_source_factories/project_source_factory.dart';
import 'package:scope/features/shop/data/data_source_factories/daily_shop_item_source_factory.dart';
import 'package:scope/features/soldiers/data/data_source_factories/soldier_source_factory.dart';
import 'package:scope/features/tasks/data/data_source_factories/task_source_factory.dart';
import 'package:scope/features/wishlist/data/data_source_factories/wishlist_item_source_factory.dart';
import 'package:scope_core/layers/data/local/daos/achievements/user_achievement_dao.dart';
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_dao.dart';
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_monster_dao.dart';
import 'package:scope_core/layers/data/local/daos/arena/arena_fight_dao.dart';
import 'package:scope_core/layers/data/local/daos/battle/dungeon_fight_dao.dart';
import 'package:scope_core/layers/data/local/daos/checklist/checklist_item_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/goal_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/goal_habit_connector_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/infocard_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_guided_journal_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_habit_connector_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_infocard_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_task_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/task_goal_connector_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_completion_logs_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_completion_projection_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_intervals_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_units_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/premade_habits_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/daily_shop_items_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/equipped_item_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/inventory_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/item_instances_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/wishlist_items_dao.dart';
import 'package:scope_core/layers/data/local/daos/journal/guided_journal_question_set_dao.dart';
import 'package:scope_core/layers/data/local/daos/journal/journal_entry_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_encounter_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_monster_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_required_habit_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_monster_dao.dart';
import 'package:scope_core/layers/data/local/daos/projects/project_dao.dart';
import 'package:scope_core/layers/data/local/daos/soldiers/soldier_dao.dart';
import 'package:scope_core/layers/data/local/daos/tasks/task_dao.dart';
import 'package:scope_core/layers/data/local/daos/tasks/time_period_dao.dart';
import 'package:scope_core/layers/data/local/daos/users/user_dao.dart';
import 'package:scope_core/layers/data/local/data_source_factories/time_period_source_factory.dart';
import 'package:scope_core/layers/data/local/data_source_factories/user_source_factory.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';

typedef LocalDataSourcesMap =
    Map<String, LocalDbDataSource<BaseModel, dynamic>>;

class LocalRepositoriesFactory {
  static final LocalDataSourcesMap customLocalRepositories = {
    // Achievement entities
    UserAchievementSourceFactory.dataSourceKey:
        UserAchievementSourceFactory.createSource(
          getIt<UserAchievementDao>(),
        ),
    // Task entities
    TaskSourceFactory.dataSourceKey: TaskSourceFactory.createSource(
      getIt<TaskDao>(),
    ),
    TimePeriodSourceFactory.dataSourceKey: TimePeriodSourceFactory.createSource(
      getIt<TimePeriodDao>(),
    ),
    // Habit entities
    HabitUnitSourceFactory.dataSourceKey: HabitUnitSourceFactory.createSource(
      getIt<HabitUnitsDao>(),
    ),
    PremadeHabitSourceFactory.dataSourceKey:
        PremadeHabitSourceFactory.createSource(getIt<PremadeHabitsDao>()),
    HabitIntervalSourceFactory.dataSourceKey:
        HabitIntervalSourceFactory.createSource(
          getIt<HabitIntervalsDao>(),
        ),
    HabitSourceFactory.dataSourceKey: HabitSourceFactory.createSource(
      getIt<HabitDao>(),
    ),
    HabitCompletionLogSourceFactory.dataSourceKey:
        HabitCompletionLogSourceFactory.createSource(
          getIt<HabitCompletionLogsDao>(),
        ),
    HabitCompletionProjectionSourceFactory.dataSourceKey:
        HabitCompletionProjectionSourceFactory.createSource(
          getIt<HabitCompletionProjectionDao>(),
        ),
    // Inventory entities
    ItemInstanceSourceFactory.dataSourceKey:
        ItemInstanceSourceFactory.createSource(
          getIt<ItemInstancesDao>(),
        ),
    EquippedItemSourceFactory.dataSourceKey:
        EquippedItemSourceFactory.createSource(
          getIt<EquippedItemDao>(),
        ),
    DailyShopItemSourceFactory.dataSourceKey:
        DailyShopItemSourceFactory.createSource(
          getIt<DailyShopItemsDao>(),
        ),
    WishlistItemSourceFactory.dataSourceKey:
        WishlistItemSourceFactory.createSource(
          getIt<WishlistItemsDao>(),
        ),
    // Inventory entries
    InventorySourceFactory.dataSourceKey: InventorySourceFactory.createSource(
      getIt<InventoryDao>(),
    ),
    // Adventure board entities
    AdventureQuestSourceFactory.dataSourceKey:
        AdventureQuestSourceFactory.createSource(
          getIt<AdventureQuestDao>(),
        ),
    AdventureQuestMonsterSourceFactory.dataSourceKey:
        AdventureQuestMonsterSourceFactory.createSource(
          getIt<AdventureQuestMonsterDao>(),
        ),
    // Soldier entities
    SoldierSourceFactory.dataSourceKey: SoldierSourceFactory.createSource(
      getIt<SoldierDao>(),
    ),
    // Journal entities
    JournalEntrySourceFactory.dataSourceKey:
        JournalEntrySourceFactory.createSource(getIt<JournalEntryDao>()),
    // Goal entities
    GoalSourceFactory.dataSourceKey: GoalSourceFactory.createSource(
      getIt<GoalDao>(),
    ),
    GoalHabitConnectorSourceFactory.dataSourceKey:
        GoalHabitConnectorSourceFactory.createSource(
          getIt<GoalHabitConnectorDao>(),
        ),
    TaskGoalConnectorSourceFactory.dataSourceKey:
        TaskGoalConnectorSourceFactory.createSource(
          getIt<TaskGoalConnectorDao>(),
        ),
    PremadeGoalSourceFactory.dataSourceKey:
        PremadeGoalSourceFactory.createSource(getIt<PremadeGoalDao>()),
    PremadeTaskSourceFactory.dataSourceKey:
        PremadeTaskSourceFactory.createSource(getIt<PremadeTaskDao>()),
    PremadeGoalHabitConnectorSourceFactory.dataSourceKey:
        PremadeGoalHabitConnectorSourceFactory.createSource(
          getIt<PremadeGoalHabitConnectorDao>(),
        ),
    // Infocard entities
    PremadeInfocardSourceFactory.dataSourceKey:
        PremadeInfocardSourceFactory.createSource(
          getIt<PremadeInfocardDao>(),
        ),
    InfocardSourceFactory.dataSourceKey: InfocardSourceFactory.createSource(
      getIt<InfocardDao>(),
    ),
    // Journal question set entities
    GuidedJournalQuestionSetSourceFactory.dataSourceKey:
        GuidedJournalQuestionSetSourceFactory.createSource(
          getIt<GuidedJournalQuestionSetDao>(),
        ),
    // Goal guided journal entities
    PremadeGoalGuidedJournalSourceFactory.dataSourceKey:
        PremadeGoalGuidedJournalSourceFactory.createSource(
          getIt<PremadeGoalGuidedJournalDao>(),
        ),
    // Project entities
    ProjectSourceFactory.dataSourceKey: ProjectSourceFactory.createSource(
      getIt<ProjectDao>(),
    ),
    // Checklist entities
    ChecklistItemSourceFactory.dataSourceKey:
        ChecklistItemSourceFactory.createSource(
          getIt<ChecklistItemDao>(),
        ),
    // User entities
    UserSourceFactory.dataSourceKey: UserSourceFactory.createSource(
      getIt<UserDao>(),
    ),
    // Monster entities
    PremadeMonsterSourceFactory.dataSourceKey:
        PremadeMonsterSourceFactory.createSource(getIt<PremadeMonsterDao>()),
    PremadeDungeonSourceFactory.dataSourceKey:
        PremadeDungeonSourceFactory.createSource(getIt<PremadeDungeonDao>()),
    PremadeDungeonEncounterSourceFactory.dataSourceKey:
        PremadeDungeonEncounterSourceFactory.createSource(
          getIt<PremadeDungeonEncounterDao>(),
        ),
    PremadeDungeonMonsterSourceFactory.dataSourceKey:
        PremadeDungeonMonsterSourceFactory.createSource(
          getIt<PremadeDungeonMonsterDao>(),
        ),
    PremadeDungeonRequiredHabitSourceFactory.dataSourceKey:
        PremadeDungeonRequiredHabitSourceFactory.createSource(
          getIt<PremadeDungeonRequiredHabitDao>(),
        ),
    // Arena entities
    ArenaFightSourceFactory.dataSourceKey: ArenaFightSourceFactory.createSource(
      getIt<ArenaFightDao>(),
    ),
    // Battle entities
    DungeonFightSourceFactory.dataSourceKey:
        DungeonFightSourceFactory.createSource(
          getIt<DungeonFightDao>(),
        ),
  };
}
