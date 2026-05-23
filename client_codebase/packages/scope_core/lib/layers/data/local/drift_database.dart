import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:scope_core/layers/data/local/daos/achievements/user_achievement_dao.dart';
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_dao.dart';
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_monster_dao.dart';
import 'package:scope_core/layers/data/local/daos/arena/arena_fight_dao.dart';
import 'package:scope_core/layers/data/local/daos/battle/dungeon_fight_dao.dart';
import 'package:scope_core/layers/data/local/daos/checklist/checklist_item_dao.dart';
import 'package:scope_core/layers/data/local/daos/events/user_event_dao.dart';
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
import 'package:scope_core/layers/data/local/database_setup.dart';
import 'package:scope_core/layers/data/local/schema_versions.dart' as schema;
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/achievements/user_achievements_table.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_monsters_table.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quests_table.dart';
import 'package:scope_core/layers/data/local/tables/arena/arena_fights_table.dart';
import 'package:scope_core/layers/data/local/tables/battle/dungeon_fights_table.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_item_type.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_items_table.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/data/local/tables/events/user_event_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_habit_connectors_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/goals_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/infocards_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_goal_guided_journals_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_goal_habit_connectors_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_goals_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_infocards_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_tasks_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/task_goal_connectors_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_completion_logs_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_completion_projections_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habits_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/premade_habits_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/daily_shop_items_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipped_items_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/inventory_entries_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_instances_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_item_status.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_items_table.dart';
import 'package:scope_core/layers/data/local/tables/journal/guided_journal_question_sets_table.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entries_table.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/data/local/tables/journal/retrospection_category.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeon_encounters_table.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeon_monsters_table.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeon_required_habits_table.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeons_table.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_monsters_table.dart';
import 'package:scope_core/layers/data/local/tables/projects/project_table.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldiers_table.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';
import 'package:scope_core/layers/domain/models/onboarding/onboarding_enums.dart';

part 'drift_database.g.dart';

@DriftDatabase(
  tables: [
    UserAchievementsTable,
    HabitsTable,
    PremadeHabitsTable,
    HabitUnitsTable,
    HabitIntervalsTable,
    HabitCompletionLogsTable,
    HabitCompletionProjectionsTable,
    ItemInstancesTable,
    DailyShopItemsTable,
    WishlistItemsTable,
    InventoryEntriesTable,
    EquippedItemsTable,
    SoldiersTable,
    ProjectsTable,
    TasksTable,
    TimePeriodsTable,
    UsersTable,
    UserEventsTable,
    GoalsTable,
    PremadeGoalsTable,
    PremadeTasksTable,
    PremadeInfocardsTable,
    InfocardsTable,
    TaskGoalConnectorsTable,
    PremadeGoalHabitConnectorsTable,
    GuidedJournalQuestionSetsTable,
    PremadeGoalGuidedJournalsTable,
    GoalHabitConnectorsTable,
    JournalEntriesTable,
    ChecklistItemsTable,
    PremadeMonstersTable,
    PremadeDungeonsTable,
    PremadeDungeonEncountersTable,
    PremadeDungeonMonstersTable,
    PremadeDungeonRequiredHabitsTable,
    AdventureQuestsTable,
    AdventureQuestMonstersTable,
    ArenaFightsTable,
    DungeonFightsTable,
  ],

  daos: [
    UserAchievementDao,
    HabitDao,
    HabitUnitsDao,
    HabitIntervalsDao,
    HabitCompletionLogsDao,
    HabitCompletionProjectionDao,
    ItemInstancesDao,
    DailyShopItemsDao,
    WishlistItemsDao,
    InventoryDao,
    EquippedItemDao,
    SoldierDao,
    ProjectDao,
    TaskDao,
    TimePeriodDao,
    UserDao,
    UserEventsDao,
    GoalDao,
    PremadeGoalDao,
    PremadeTaskDao,
    PremadeInfocardDao,
    InfocardDao,
    TaskGoalConnectorDao,
    PremadeGoalHabitConnectorDao,
    GuidedJournalQuestionSetDao,
    PremadeGoalGuidedJournalDao,
    GoalHabitConnectorDao,
    JournalEntryDao,
    ChecklistItemDao,
    PremadeMonsterDao,
    PremadeDungeonDao,
    PremadeDungeonEncounterDao,
    PremadeDungeonMonsterDao,
    PremadeDungeonRequiredHabitDao,
    AdventureQuestDao,
    AdventureQuestMonsterDao,
    ArenaFightDao,
    DungeonFightDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// Creates an encrypted database instance.
  ///
  /// [passphrase] - The SQLCipher encryption passphrase
  /// [dbPath] - Full path to the database file
  AppDatabase._internal({
    required String passphrase,
    required String dbPath,
  }) : super(
         createEncryptedDatabaseConnection(
           passphrase: passphrase,
           dbPath: dbPath,
         ),
       );

  /// Creates an unencrypted in-memory database for integration tests.
  ///
  /// Uses plain SQLite (no SQLCipher) with no file I/O. Each instance is
  /// isolated and disposable - perfect for tests that need a fresh database.
  /// `closeStreamsSynchronously` prevents Drift from keeping stream timers
  /// open after unsubscribe, avoiding "timer still pending" errors in tests.
  @visibleForTesting
  AppDatabase.forTesting()
    : super(
        DatabaseConnection(
          NativeDatabase.memory(),
          closeStreamsSynchronously: true,
        ),
      );

  /// Constructor used by drift's SchemaVerifier in migration tests.
  /// Accepts a preconstructed executor so the verifier can hand us a
  /// connection opened at a specific historical schema version.
  @visibleForTesting
  AppDatabase.forMigrationTest(super.executor);

  /// Preserved instance reused across app resets (logout/account deletion)
  /// to avoid creating a duplicate encrypted database connection.
  ///
  /// Set by [preserveForReset], consumed by `DatabaseModule.provideDatabase`.
  static AppDatabase? _preservedInstance;

  /// Stash the current instance for reuse after `getIt.reset()`.
  // ignore: use_setters_to_change_properties
  static void preserveForReset(AppDatabase database) {
    _preservedInstance = database;
  }

  /// Returns and clears the preserved instance, or null if none exists.
  static AppDatabase? consumePreserved() {
    final db = _preservedInstance;
    _preservedInstance = null;
    return db;
  }

  /// Factory method to create the database asynchronously.
  /// This allows fetching the database path before construction.
  static Future<AppDatabase> openOrCreate({
    required String passphrase,
    String dbName = 'scope_db',
  }) async {
    final dbPath = await getDatabasePath(dbName);
    return AppDatabase._internal(passphrase: passphrase, dbPath: dbPath);
  }

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      // Drift recommends disabling foreign_keys during schema migrations and
      // running the steps inside a transaction. FKs are re-enabled in
      // beforeOpen. See https://drift.simonbinder.eu/migrations/api/.
      await customStatement('PRAGMA foreign_keys = OFF');
      await transaction(() async {
        await m.runMigrationSteps(
          from: from,
          to: to,
          steps: schema.migrationSteps(
            from1To2: (m, s) async {
              // Per-device reset cursor - see UsersTable.lastResetAtUtc.
              await m.addColumn(s.usersTable, s.usersTable.lastResetAtUtc);
            },
            from2To3: (m, s) async {
              // Tracks whether a completion log was followed by a won
              // timer battle. Used to gate the bonus XP grant.
              await m.addColumn(
                s.habitCompletionLogsTable,
                s.habitCompletionLogsTable.wonTimerBattle,
              );
            },
            from3To4: (m, s) async {
              // Optional remote image for items granted as gifts. When set,
              // the UI loads from this URL and falls back to imagePath.
              await m.addColumn(
                s.itemInstancesTable,
                s.itemInstancesTable.imageUrl,
              );
            },
          ),
        );
      });
      // FKs were disabled during migration, so SQLite did not validate
      // references as rows moved around. Ask it to scan the whole database
      // now and report any orphaned rows or broken FK chains introduced by
      // a migration step. Debug-only: failures here indicate a bug in a
      // migration step, not something a user could trigger.
      if (kDebugMode) {
        final wrongFks = await customSelect(
          'PRAGMA foreign_key_check',
        ).get();
        assert(
          wrongFks.isEmpty,
          '${wrongFks.map((e) => e.data)}',
        );
      }
    },
    beforeOpen: (details) async {
      // Delete and recreate all tables on every open (for development purposes)
      if (kDebugMode) {
        // final m = createMigrator();

        for (final table in allTables) {
          // Skip users table to preserve user data
          if (table.actualTableName == 'users_table') {
            continue;
          }

          //await m.deleteTable(table.actualTableName);
          //await m.createTable(table);
        }
      }

      // Re-enable foreign keys after migration completes.
      await customStatement('PRAGMA foreign_keys = ON');

      // Seeding runs on every open, not only on create/upgrade, because the
      // app wipes user data on logout/account deletion - without unconditional
      // re-seeding, default catalogs (premade habits, units, intervals, etc.)
      // would be missing after the next sign-in. The seeder is idempotent,
      // so running on ordinary opens is safe and also delivers new default
      // content shipped in app releases that don't bump `schemaVersion`.
      await seedDefaultData();
    },
  );

  ///
  /// Upload new certificate directly from mee-sign settings
  ///

  /// Seeds the database with default data (categories, units, intervals,
  /// premade habits, projections).
  ///
  /// Called from [beforeOpen] migration and after [deleteAllUserData]
  /// during app reset on logout/account deletion.
  Future<void> seedDefaultData() async {
    // Add default habit units
    final habitUnitsDao = HabitUnitsDao(this);
    final defaultUnits = DefaultDbData.defaultHabitUnits;
    await Future.wait(
      defaultUnits.map(
        (unit) => habitUnitsDao.insertEntity(
          unit,
          isDeleted: false,
          needsSync: false,
        ),
      ),
    );

    // Add default habit intervals
    final habitIntervalsDao = HabitIntervalsDao(this);
    final defaultIntervals = DefaultDbData.defaultHabitIntervals;
    await Future.wait(
      defaultIntervals.map(
        (interval) => habitIntervalsDao.insertEntity(
          interval,
          isDeleted: false,
          needsSync: false,
        ),
      ),
    );

    // Add default premade habits
    final habitDao = PremadeHabitsDao(this);
    final defaultPremadeHabits = DefaultDbData.predefinedHabits;
    await Future.wait(
      defaultPremadeHabits.map(
        (habit) =>
            habitDao.insertEntity(habit, isDeleted: false, needsSync: false),
      ),
    );

    // Add default habit completion projections
    final habitProjectionDao = HabitCompletionProjectionDao(this);
    final defaultProjections = DefaultDbData.defaultHabitProjections;
    await Future.wait(
      defaultProjections.map(
        (projection) => habitProjectionDao.insertEntity(
          projection,
          isDeleted: false,
          needsSync: false,
        ),
      ),
    );

    // Add default premade monsters (no FK deps)
    final premadeMonsterDao = PremadeMonsterDao(this);
    await Future.wait(
      DefaultDbData.defaultPremadeMonsters.map(
        (monster) => premadeMonsterDao.insertEntity(
          monster,
          isDeleted: false,
          needsSync: false,
        ),
      ),
    );

    // Add default premade dungeons (no FK deps)
    final premadeDungeonDao = PremadeDungeonDao(this);
    await Future.wait(
      DefaultDbData.defaultPremadeDungeons.map(
        (dungeon) => premadeDungeonDao.insertEntity(
          dungeon,
          isDeleted: false,
          needsSync: false,
        ),
      ),
    );

    // Add default premade goals (sequential to respect parent FK order)
    // Goals reference dungeons via premadeDungeonId (deferred FK)
    final premadeGoalDao = PremadeGoalDao(this);
    for (final goal in DefaultDbData.defaultPremadeGoals) {
      await premadeGoalDao.insertEntity(
        goal,
        isDeleted: false,
        needsSync: false,
      );
    }

    // Add default premade tasks
    final premadeTaskDao = PremadeTaskDao(this);
    await Future.wait(
      DefaultDbData.defaultPremadeTasks.map(
        (task) => premadeTaskDao.insertEntity(
          task,
          isDeleted: false,
          needsSync: false,
        ),
      ),
    );

    // Add default guided journal question sets
    final guidedJournalQuestionSetDao = GuidedJournalQuestionSetDao(this);
    await Future.wait(
      DefaultDbData.defaultGuidedJournalQuestionSets.map(
        (questionSet) => guidedJournalQuestionSetDao.insertEntity(
          questionSet,
          isDeleted: false,
          needsSync: false,
        ),
      ),
    );

    // Add default premade goal guided journals
    final premadeGoalGuidedJournalDao = PremadeGoalGuidedJournalDao(this);
    await Future.wait(
      DefaultDbData.defaultPremadeGoalGuidedJournals.map(
        (entry) => premadeGoalGuidedJournalDao.insertEntity(
          entry,
          isDeleted: false,
          needsSync: false,
        ),
      ),
    );

    // Add default premade infocards
    final premadeInfocardDao = PremadeInfocardDao(this);
    await Future.wait(
      DefaultDbData.defaultPremadeInfocards.map(
        (infocard) => premadeInfocardDao.insertEntity(
          infocard,
          isDeleted: false,
          needsSync: false,
        ),
      ),
    );

    // Add default premade goal-habit connectors
    final premadeGoalHabitConnectorDao = PremadeGoalHabitConnectorDao(this);
    await Future.wait(
      DefaultDbData.defaultPremadeGoalHabitConnectors.map(
        (connector) => premadeGoalHabitConnectorDao.insertEntity(
          connector,
          isDeleted: false,
          needsSync: false,
        ),
      ),
    );

    // Add default premade dungeon required habits
    final premadeDungeonRequiredHabitDao = PremadeDungeonRequiredHabitDao(this);
    await Future.wait(
      DefaultDbData.defaultPremadeDungeonRequiredHabits.map(
        (entry) => premadeDungeonRequiredHabitDao.insertEntity(
          entry,
          isDeleted: false,
          needsSync: false,
        ),
      ),
    );

    // Add default premade dungeon encounters (FK → premade_dungeons)
    final premadeDungeonEncounterDao = PremadeDungeonEncounterDao(this);
    await Future.wait(
      DefaultDbData.defaultPremadeDungeonEncounters.map(
        (encounter) => premadeDungeonEncounterDao.insertEntity(
          encounter,
          isDeleted: false,
          needsSync: false,
        ),
      ),
    );

    // Add default premade dungeon monsters (FK → encounters + monsters)
    final premadeDungeonMonsterDao = PremadeDungeonMonsterDao(this);
    await Future.wait(
      DefaultDbData.defaultPremadeDungeonMonsters.map(
        (monster) => premadeDungeonMonsterDao.insertEntity(
          monster,
          isDeleted: false,
          needsSync: false,
        ),
      ),
    );
  }

  /// Wipes all user data and re-seeds defaults (categories, units, etc.).
  ///
  /// Called during app reset on logout/account deletion to return the
  /// database to a clean state without recreating the connection.
  Future<void> resetToDefaults() async {
    await deleteAllUserData();
    await seedDefaultData();
  }

  /// Deletes all rows from every table in reverse order to respect
  /// foreign key constraints.
  Future<void> deleteAllUserData() async {
    await transaction(() async {
      final tables = allTables.toList().reversed;
      for (final table in tables) {
        await delete(table).go();
      }
    });
  }

  /// Resets user data for account reset: hard-deletes all data except
  /// the user record, resets user profile fields, and re-seeds defaults.
  ///
  /// Unlike [deleteAllUserData], this preserves the user row (keeping
  /// username, email, etc.) and only resets progression fields.
  Future<void> resetUserDataForAccountReset() async {
    await transaction(() async {
      // Hard delete all rows from every table except users
      final tables = allTables.toList().reversed;
      for (final table in tables) {
        if (table is! UsersTable) {
          await delete(table).go();
        }
      }

      // Reset user profile progression fields while keeping identity
      await (update(usersTable)..where((_) => const Constant(true))).write(
        const UsersTableCompanion(
          goldAmount: Value(0),
          silverAmount: Value(0),
          expAmount: Value(0),
          armor: Value(0),
          strength: Value(0),
          intelligence: Value(0),
          speed: Value(0),
          luck: Value(0),
          vitality: Value(0),
          realLifeStrength: Value(50),
          realLifeIntelligence: Value(50),
          realLifeSocial: Value(50),
          realLifeVitality: Value(50),
          realLifeClarity: Value(50),
          realLifeCharisma: Value(50),
          realLifeWillpower: Value(50),
          avatarClass: Value(null),
          hasCompletedChecklist: Value(false),
          profilePictureFilename: Value(null),
        ),
      );
    });

    // Re-seed premade/default data
    await seedDefaultData();
  }
}
