// ignore_for_file: avoid_redundant_argument_values - descriptors pass many
// fields explicitly for readability; consistency is more valuable than
// concision here.

import 'package:drift/drift.dart';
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
import 'package:scope_core/layers/data/local/data_source_factories/time_period_source_factory.dart';
import 'package:scope_core/layers/data/local/data_source_factories/user_source_factory.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_item_type.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_completion_projections_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_item_status.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/data/remote/dto/achievements/user_achievement_dto.dart';
import 'package:scope_core/layers/data/remote/dto/adventure_board/adventure_quest_dto.dart';
import 'package:scope_core/layers/data/remote/dto/adventure_board/adventure_quest_monster_dto.dart';
import 'package:scope_core/layers/data/remote/dto/arena/arena_fight_dto.dart';
import 'package:scope_core/layers/data/remote/dto/battle/dungeon_fight_dto.dart';
import 'package:scope_core/layers/data/remote/dto/checklist/checklist_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/goal_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/goal_habit_connector_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/infocard_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_goal_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_goal_guided_journal_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_goal_habit_connector_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_infocard_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_task_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/task_goal_connector_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_completion_log_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_completion_projection_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_interval_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_unit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/premade_habit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/daily_shop_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/equipped_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/inventory_entry_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/wishlist_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/items/item_instance_dto.dart';
import 'package:scope_core/layers/data/remote/dto/journal/guided_journal_question_set_dto.dart';
import 'package:scope_core/layers/data/remote/dto/journal/journal_entry_dto.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_dungeon_dto.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_dungeon_encounter_dto.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_dungeon_monster_dto.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_dungeon_required_habit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_monster_dto.dart';
import 'package:scope_core/layers/data/remote/dto/projects/project_dto.dart';
import 'package:scope_core/layers/data/remote/dto/soldiers/soldier_dto.dart';
import 'package:scope_core/layers/data/remote/dto/sync/response/sync_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/tasks/task_dto.dart';
import 'package:scope_core/layers/data/remote/dto/time_periods/time_period_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/user_dto.dart';

import 'sync_integration_test_harness.dart';

// Slice of a local row that matters for sync state assertions, returned by
// EntityFlowCase.readRow so the test body never touches per-entity TableData.
class RowState {
  const RowState({required this.needsSync, required this.isDeleted});

  final bool needsSync;
  final bool isDeleted;
}

// Per-entity pipeline descriptor used by the parameterized sync test to
// drive a full round-trip for every adapter uniformly.
class EntityFlowCase {
  const EntityFlowCase({
    required this.name,
    required this.dataSourceKey,
    required this.sendsToServer,
    required this.seedPendingRow,
    required this.buildServerResponseDto,
    required this.installInResponse,
    required this.readRow,
  });

  // Name shown in test failure reasons.
  final String name;

  // Map key in LocalDataSourcesMap and on the adapter.
  final String dataSourceKey;

  // False for receive-only entities (PremadeHabit, User), which skip the
  // "outgoing request contains the row" check.
  final bool sendsToServer;

  // No-op for receive-only entities.
  final Future<void> Function(SyncIntegrationTestHarness h, String id)
  seedPendingRow;

  final Object Function(String id) buildServerResponseDto;

  final SyncResponseDto Function(SyncResponseDto base, Object dto)
  installInResponse;

  // Returns null if no row exists.
  final Future<RowState?> Function(SyncIntegrationTestHarness h, String id)
  readRow;
}

final _seedCreatedAt = DateTime.utc(2025, 6, 15);
final _seedUpdatedAt = DateTime.utc(2025, 6, 15);
// Server-echoed updatedAt is slightly later so incoming rows look newer
// than what the client sent.
final _responseUpdatedAt = DateTime.utc(2025, 6, 20);

// Add a descriptor here for every new synced entity. The parameterized
// pipeline test surfaces broken descriptors via the failing reason.
final List<EntityFlowCase> allEntityFlowCases = [
  EntityFlowCase(
    name: 'TimePeriod',
    dataSourceKey: TimePeriodSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.timePeriodsTable)
          .insert(
            TimePeriodsTableCompanion.insert(
              id: id,
              timeValue: DateTime.utc(2025, 7, 1),
              timePeriodType: TimePeriodType.day,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => TimePeriodDto(
      id: id,
      timeValue: DateTime.utc(2025, 7, 1),
      timePeriodType: TimePeriodType.day,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedTimePeriods: [dto as TimePeriodDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.timePeriodsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'Task',
    dataSourceKey: TaskSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.tasksTable)
          .insert(
            TasksTableCompanion.insert(
              id: id,
              name: 'seed-name',
              description: 'seed-desc',
              timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
              userId: SyncIntegrationTestHarness.kTestUserId,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => TaskDto(
      id: id,
      name: 'seed-name',
      description: 'seed-desc',
      isCompleted: false,
      timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedTasks: [dto as TaskDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.tasksTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'Habit',
    dataSourceKey: HabitSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.habitsTable)
          .insert(
            HabitsTableCompanion.insert(
              id: id,
              name: 'seed-name',
              description: 'seed-desc',
              unitId: SyncIntegrationTestHarness.kSeedHabitUnitId,
              userId: SyncIntegrationTestHarness.kTestUserId,
              categoryType: HabitCategoryType.fitness,
              iconCode: 'running',
              startDate: DateTime.utc(2025, 6, 15),
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => HabitDto(
      id: id,
      name: 'seed-name',
      description: 'seed-desc',
      isBadHabit: false,
      isPublished: false,
      unitId: SyncIntegrationTestHarness.kSeedHabitUnitId,
      categoryType: HabitCategoryType.fitness,
      iconCode: 'running',
      startDate: DateTime.utc(2025, 6, 15),
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedHabits: [dto as HabitDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.habitsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'HabitUnit',
    dataSourceKey: HabitUnitSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.habitUnitsTable)
          .insert(
            HabitUnitsTableCompanion.insert(
              id: id,
              name: 'seed-kg',
              unitType: UnitType.weight,
              userId: const Value(SyncIntegrationTestHarness.kTestUserId),
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => HabitUnitDto(
      id: id,
      name: 'seed-kg',
      unitType: UnitType.weight,
      isGlobal: false,
      isArchived: false,
      isTemplate: false,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedHabitUnits: [dto as HabitUnitDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.habitUnitsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'HabitInterval',
    dataSourceKey: HabitIntervalSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.habitIntervalsTable)
          .insert(
            HabitIntervalsTableCompanion.insert(
              id: id,
              goalIntervalType: GoalIntervalType.perDay,
              showHabitIntervalType: ShowHabitIntervalType.daily,
              showHabitOnDays: '1,2,3,4,5,6,7',
              startDate: DateTime.utc(2025, 6, 15),
              completionGoal: 1,
              habitUnitId: SyncIntegrationTestHarness.kSeedHabitUnitId,
              goalUnitId: SyncIntegrationTestHarness.kSeedHabitUnitId,
              habitId: const Value(SyncIntegrationTestHarness.kSeedHabitId),
              userId: const Value(SyncIntegrationTestHarness.kTestUserId),
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => HabitIntervalDto(
      id: id,
      goalIntervalType: GoalIntervalType.perDay,
      showHabitIntervalType: ShowHabitIntervalType.daily,
      showHabitOnDays: '1,2,3,4,5,6,7',
      startDate: DateTime.utc(2025, 6, 15),
      completionGoal: 1,
      isGlobal: false,
      habitUnitId: SyncIntegrationTestHarness.kSeedHabitUnitId,
      goalUnitId: SyncIntegrationTestHarness.kSeedHabitUnitId,
      habitId: SyncIntegrationTestHarness.kSeedHabitId,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedHabitIntervals: [dto as HabitIntervalDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.habitIntervalsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'HabitCompletionLog',
    dataSourceKey: HabitCompletionLogSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.habitCompletionLogsTable)
          .insert(
            HabitCompletionLogsTableCompanion.insert(
              id: id,
              habitId: SyncIntegrationTestHarness.kSeedHabitId,
              unitId: SyncIntegrationTestHarness.kSeedHabitUnitId,
              intervalId: SyncIntegrationTestHarness.kSeedHabitIntervalId,
              userId: SyncIntegrationTestHarness.kTestUserId,
              logValue: 5,
              gainedExperience: 10,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => HabitCompletionLogDto(
      id: id,
      habitId: SyncIntegrationTestHarness.kSeedHabitId,
      unitId: SyncIntegrationTestHarness.kSeedHabitUnitId,
      intervalId: SyncIntegrationTestHarness.kSeedHabitIntervalId,
      logTime: _seedCreatedAt,
      logValue: 5,
      gainedExperience: 10,
      logPrice: 0,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) => base.copyWith(
      syncedHabitCompletionLogs: [dto as HabitCompletionLogDto],
    ),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.habitCompletionLogsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'HabitCompletionProjection',
    dataSourceKey: HabitCompletionProjectionSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.habitCompletionProjectionsTable)
          .insert(
            HabitCompletionProjectionsTableCompanion.insert(
              id: id,
              projectionValue: 100,
              projectionDescription: 'projection',
              timePeriod: ProjectionTimePeriod.year,
              variant: ProjectionVariant.ideal,
              unitId: SyncIntegrationTestHarness.kSeedHabitUnitId,
              premadeHabitId: SyncIntegrationTestHarness.kSeedPremadeHabitId,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => HabitCompletionProjectionDto(
      id: id,
      premadeHabitId: SyncIntegrationTestHarness.kSeedPremadeHabitId,
      projectionValue: 100,
      projectionDescription: 'projection',
      timePeriod: ProjectionTimePeriod.year,
      variant: ProjectionVariant.ideal,
      unitId: SyncIntegrationTestHarness.kSeedHabitUnitId,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) => base.copyWith(
      syncedHabitCompletionProjections: [dto as HabitCompletionProjectionDto],
    ),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.habitCompletionProjectionsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'Soldier',
    dataSourceKey: SoldierSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.soldiersTable)
          .insert(
            SoldiersTableCompanion.insert(
              id: id,
              userId: SyncIntegrationTestHarness.kTestUserId,
              habitId: SyncIntegrationTestHarness.kSeedHabitId,
              name: 'Knight',
              soldierClass: SoldierClassType.knight,
              armor: 1,
              strength: 1,
              intelligence: 1,
              speed: 1,
              luck: 1,
              vitality: 1,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => SoldierDto(
      id: id,
      habitId: SyncIntegrationTestHarness.kSeedHabitId,
      name: 'Knight',
      soldierClass: SoldierClassType.knight,
      armor: 1,
      strength: 1,
      intelligence: 1,
      speed: 1,
      luck: 1,
      vitality: 1,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedSoldiers: [dto as SoldierDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.soldiersTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'JournalEntry',
    dataSourceKey: JournalEntrySourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.journalEntriesTable)
          .insert(
            JournalEntriesTableCompanion.insert(
              id: id,
              headline: 'headline',
              content: 'content',
              timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
              userId: SyncIntegrationTestHarness.kTestUserId,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => JournalEntryDto(
      id: id,
      headline: 'headline',
      content: 'content',
      timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
      purpose: JournalEntryPurpose.normalWrite,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedJournalEntries: [dto as JournalEntryDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.journalEntriesTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'Goal',
    dataSourceKey: GoalSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.goalsTable)
          .insert(
            GoalsTableCompanion.insert(
              id: id,
              name: 'Goal name',
              description: 'Goal desc',
              timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
              userId: SyncIntegrationTestHarness.kTestUserId,
              started: DateTime.utc(2025, 6, 15),
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => GoalDto(
      id: id,
      name: 'Goal name',
      description: 'Goal desc',
      timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
      isCompleted: false,
      started: DateTime.utc(2025, 6, 15),
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedGoals: [dto as GoalDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.goalsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'GoalHabitConnector',
    dataSourceKey: GoalHabitConnectorSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.goalHabitConnectorsTable)
          .insert(
            GoalHabitConnectorsTableCompanion.insert(
              id: id,
              goalId: SyncIntegrationTestHarness.kSeedGoalId,
              habitId: SyncIntegrationTestHarness.kSeedHabitId,
              userId: SyncIntegrationTestHarness.kTestUserId,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => GoalHabitConnectorDto(
      id: id,
      goalId: SyncIntegrationTestHarness.kSeedGoalId,
      habitId: SyncIntegrationTestHarness.kSeedHabitId,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) => base.copyWith(
      syncedGoalHabitConnectors: [dto as GoalHabitConnectorDto],
    ),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.goalHabitConnectorsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'TaskGoalConnector',
    dataSourceKey: TaskGoalConnectorSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.taskGoalConnectorsTable)
          .insert(
            TaskGoalConnectorsTableCompanion.insert(
              id: id,
              goalId: SyncIntegrationTestHarness.kSeedGoalId,
              taskId: SyncIntegrationTestHarness.kSeedTaskId,
              userId: SyncIntegrationTestHarness.kTestUserId,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => TaskGoalConnectorDto(
      id: id,
      goalId: SyncIntegrationTestHarness.kSeedGoalId,
      taskId: SyncIntegrationTestHarness.kSeedTaskId,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) => base.copyWith(
      syncedTaskGoalConnectors: [dto as TaskGoalConnectorDto],
    ),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.taskGoalConnectorsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'Project',
    dataSourceKey: ProjectSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.projectsTable)
          .insert(
            ProjectsTableCompanion.insert(
              id: id,
              name: 'Project',
              userId: SyncIntegrationTestHarness.kTestUserId,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => ProjectDto(
      id: id,
      name: 'Project',
      description: '',
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedProjects: [dto as ProjectDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.projectsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'Infocard',
    dataSourceKey: InfocardSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.infocardsTable)
          .insert(
            InfocardsTableCompanion.insert(
              id: id,
              name: 'Info',
              content: 'Content',
              timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
              goalId: SyncIntegrationTestHarness.kSeedGoalId,
              userId: SyncIntegrationTestHarness.kTestUserId,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => InfocardDto(
      id: id,
      name: 'Info',
      content: 'Content',
      isRead: false,
      timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
      goalId: SyncIntegrationTestHarness.kSeedGoalId,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedInfocards: [dto as InfocardDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.infocardsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'ChecklistItem',
    dataSourceKey: ChecklistItemSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.checklistItemsTable)
          .insert(
            ChecklistItemsTableCompanion.insert(
              id: id,
              userId: SyncIntegrationTestHarness.kTestUserId,
              itemType: ChecklistItemType.createCustomHabit,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => ChecklistItemDto(
      id: id,
      itemType: ChecklistItemType.createCustomHabit,
      isCompleted: false,
      completedAtUtc: null,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedChecklistItems: [dto as ChecklistItemDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.checklistItemsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'UserAchievement',
    dataSourceKey: UserAchievementSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.userAchievementsTable)
          .insert(
            UserAchievementsTableCompanion.insert(
              id: id,
              achievementDefinitionId: 'first-habit',
              userId: SyncIntegrationTestHarness.kTestUserId,
              achievedAt: DateTime.utc(2025, 6, 15),
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => UserAchievementDto(
      id: id,
      achievementDefinitionId: 'first-habit',
      achievedAt: DateTime.utc(2025, 6, 15),
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedUserAchievements: [dto as UserAchievementDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.userAchievementsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'ItemInstance',
    dataSourceKey: ItemInstanceSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.itemInstancesTable)
          .insert(
            ItemInstancesTableCompanion.insert(
              id: id,
              userId: SyncIntegrationTestHarness.kTestUserId,
              name: 'Sword',
              description: '',
              imagePath: '/items/sword.png',
              itemType: ItemType.weapon,
              baseStats: '{}',
              bonusStats: '{}',
              itemLevel: 1,
              rarity: ItemRarity.common,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => ItemInstanceDto(
      id: id,
      name: 'Sword',
      description: '',
      imagePath: '/items/sword.png',
      itemType: ItemType.weapon,
      baseStats: '{}',
      bonusStats: '{}',
      buyPrice: 0,
      itemLevel: 1,
      rarity: ItemRarity.common,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedItemInstances: [dto as ItemInstanceDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.itemInstancesTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'InventoryEntry',
    dataSourceKey: InventorySourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.inventoryEntriesTable)
          .insert(
            InventoryEntriesTableCompanion.insert(
              id: id,
              itemId: SyncIntegrationTestHarness.kSeedItemInstanceId,
              userId: SyncIntegrationTestHarness.kTestUserId,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => InventoryEntryDto(
      id: id,
      itemId: SyncIntegrationTestHarness.kSeedItemInstanceId,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedInventoryEntries: [dto as InventoryEntryDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.inventoryEntriesTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'EquippedItem',
    dataSourceKey: EquippedItemSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.equippedItemsTable)
          .insert(
            EquippedItemsTableCompanion.insert(
              id: id,
              userId: SyncIntegrationTestHarness.kTestUserId,
              slot: EquipmentSlot.weapon,
              itemInstanceId: SyncIntegrationTestHarness.kSeedItemInstanceId,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => EquippedItemDto(
      id: id,
      slot: EquipmentSlot.weapon,
      itemInstanceId: SyncIntegrationTestHarness.kSeedItemInstanceId,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedEquippedItems: [dto as EquippedItemDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.equippedItemsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'DailyShopItem',
    dataSourceKey: DailyShopItemSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.dailyShopItemsTable)
          .insert(
            DailyShopItemsTableCompanion.insert(
              id: id,
              userId: SyncIntegrationTestHarness.kTestUserId,
              name: 'Staff',
              description: '',
              imagePath: '/items/staff.png',
              itemType: ItemType.weapon,
              baseStats: '{}',
              bonusStats: '{}',
              itemLevel: 1,
              rarity: ItemRarity.common,
              templateId: 'template-staff',
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => DailyShopItemDto(
      id: id,
      name: 'Staff',
      description: '',
      imagePath: '/items/staff.png',
      itemType: ItemType.weapon,
      baseStats: '{}',
      bonusStats: '{}',
      buyPrice: 0,
      itemLevel: 1,
      rarity: ItemRarity.common,
      templateId: 'template-staff',
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedDailyShopItems: [dto as DailyShopItemDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.dailyShopItemsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'WishlistItem',
    dataSourceKey: WishlistItemSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.wishlistItemsTable)
          .insert(
            WishlistItemsTableCompanion.insert(
              id: id,
              userId: SyncIntegrationTestHarness.kTestUserId,
              name: 'Bike',
              silverPrice: 100,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => WishlistItemDto(
      id: id,
      name: 'Bike',
      silverPrice: 100,
      status: WishlistItemStatus.active,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedWishlistItems: [dto as WishlistItemDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.wishlistItemsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'AdventureQuest',
    dataSourceKey: AdventureQuestSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.adventureQuestsTable)
          .insert(
            AdventureQuestsTableCompanion.insert(
              id: id,
              name: 'Quest',
              description: '',
              templateId: 'template',
              journeyImagePath: '/q.png',
              tier: AdventureQuestTier.bossFightOnly,
              timerMinutes: 30,
              revealAt: DateTime.utc(2025, 6, 15),
              userId: SyncIntegrationTestHarness.kTestUserId,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => AdventureQuestDto(
      id: id,
      name: 'Quest',
      description: '',
      templateId: 'template',
      journeyImagePath: '/q.png',
      tier: AdventureQuestTier.bossFightOnly,
      maxSoldiers: 3,
      hasSoldierPhase: false,
      timerMinutes: 30,
      goldReward: 0,
      isCompleted: false,
      isVictory: false,
      isDefeated: false,
      revealAt: DateTime.utc(2025, 6, 15),
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedAdventureQuests: [dto as AdventureQuestDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.adventureQuestsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'AdventureQuestMonster',
    dataSourceKey: AdventureQuestMonsterSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.adventureQuestMonstersTable)
          .insert(
            AdventureQuestMonstersTableCompanion.insert(
              id: id,
              adventureQuestId:
                  SyncIntegrationTestHarness.kSeedAdventureQuestId,
              premadeMonsterId:
                  SyncIntegrationTestHarness.kSeedPremadeMonsterId,
              userId: SyncIntegrationTestHarness.kTestUserId,
              level: 1,
              position: 0,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => AdventureQuestMonsterDto(
      id: id,
      adventureQuestId: SyncIntegrationTestHarness.kSeedAdventureQuestId,
      premadeMonsterId: SyncIntegrationTestHarness.kSeedPremadeMonsterId,
      level: 1,
      position: 0,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) => base.copyWith(
      syncedAdventureQuestMonsters: [dto as AdventureQuestMonsterDto],
    ),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.adventureQuestMonstersTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'ArenaFight',
    dataSourceKey: ArenaFightSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.arenaFightsTable)
          .insert(
            ArenaFightsTableCompanion.insert(
              id: id,
              userId: SyncIntegrationTestHarness.kTestUserId,
              opponentId: 'opponent-1',
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => ArenaFightDto(
      id: id,
      opponentId: 'opponent-1',
      isVictory: false,
      numberOfTurns: 0,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedArenaFights: [dto as ArenaFightDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.arenaFightsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'DungeonFight',
    dataSourceKey: DungeonFightSourceFactory.dataSourceKey,
    sendsToServer: true,
    seedPendingRow: (h, id) async {
      await h.database
          .into(h.database.dungeonFightsTable)
          .insert(
            DungeonFightsTableCompanion.insert(
              id: id,
              dungeonId: SyncIntegrationTestHarness.kSeedPremadeDungeonId,
              userId: SyncIntegrationTestHarness.kTestUserId,
              createdAt: Value(_seedCreatedAt),
              updatedAtUtc: _seedUpdatedAt,
              needsSync: const Value(true),
            ),
          );
    },
    buildServerResponseDto: (id) => DungeonFightDto(
      id: id,
      dungeonId: SyncIntegrationTestHarness.kSeedPremadeDungeonId,
      isVictory: false,
      numberOfAttempts: 0,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedDungeonFights: [dto as DungeonFightDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.dungeonFightsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'User',
    dataSourceKey: UserSourceFactory.dataSourceKey,
    sendsToServer: false,
    seedPendingRow: (h, id) async {
      // Receive-only, no pending row. The test checks the echoed row gets
      // upserted fresh.
    },
    buildServerResponseDto: (id) => UserDto(
      id: id,
      userName: 'NewUser',
      email: 'new@example.com',
      isAnonymous: false,
      isDeleted: false,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      avatarClass: AvatarClass.knight,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedUsers: [dto as UserDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.usersTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'PremadeHabit',
    dataSourceKey: PremadeHabitSourceFactory.dataSourceKey,
    sendsToServer: false,
    seedPendingRow: (h, id) async {},
    buildServerResponseDto: (id) => PremadeHabitDto(
      id: id,
      name: 'Premade',
      description: '',
      isBadHabit: false,
      acceptedUnitType: UnitType.weight,
      unitId: SyncIntegrationTestHarness.kSeedHabitUnitId,
      intervalId: SyncIntegrationTestHarness.kSeedHabitIntervalId,
      categoryType: HabitCategoryType.fitness,
      iconCode: 'running',
      numberOfUsers: 0,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedPremadeHabits: [dto as PremadeHabitDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.premadeHabitsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'PremadeGoal',
    dataSourceKey: PremadeGoalSourceFactory.dataSourceKey,
    sendsToServer: false,
    seedPendingRow: (h, id) async {},
    buildServerResponseDto: (id) => PremadeGoalDto(
      id: id,
      name: 'Premade Goal',
      description: '',
      difficulty: 1,
      categoryType: GoalCategoryType.fitness,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedPremadeGoals: [dto as PremadeGoalDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.premadeGoalsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'PremadeTask',
    dataSourceKey: PremadeTaskSourceFactory.dataSourceKey,
    sendsToServer: false,
    seedPendingRow: (h, id) async {},
    buildServerResponseDto: (id) => PremadeTaskDto(
      id: id,
      name: 'Premade Task',
      description: '',
      premadeGoalId: SyncIntegrationTestHarness.kSeedPremadeGoalId,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedPremadeTasks: [dto as PremadeTaskDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.premadeTasksTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'PremadeGoalHabitConnector',
    dataSourceKey: PremadeGoalHabitConnectorSourceFactory.dataSourceKey,
    sendsToServer: false,
    seedPendingRow: (h, id) async {},
    buildServerResponseDto: (id) => PremadeGoalHabitConnectorDto(
      id: id,
      premadeGoalId: SyncIntegrationTestHarness.kSeedPremadeGoalId,
      premadeHabitId: SyncIntegrationTestHarness.kSeedPremadeHabitId,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) => base.copyWith(
      syncedPremadeGoalHabitConnectors: [dto as PremadeGoalHabitConnectorDto],
    ),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.premadeGoalHabitConnectorsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'PremadeInfocard',
    dataSourceKey: PremadeInfocardSourceFactory.dataSourceKey,
    sendsToServer: false,
    seedPendingRow: (h, id) async {},
    buildServerResponseDto: (id) => PremadeInfocardDto(
      id: id,
      name: 'Info',
      content: 'Content',
      premadeGoalId: SyncIntegrationTestHarness.kSeedPremadeGoalId,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedPremadeInfocards: [dto as PremadeInfocardDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.premadeInfocardsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'PremadeGoalGuidedJournal',
    dataSourceKey: PremadeGoalGuidedJournalSourceFactory.dataSourceKey,
    sendsToServer: false,
    seedPendingRow: (h, id) async {},
    buildServerResponseDto: (id) => PremadeGoalGuidedJournalDto(
      id: id,
      premadeGoalId: SyncIntegrationTestHarness.kSeedPremadeGoalId,
      guidedJournalQuestionSetId:
          SyncIntegrationTestHarness.kSeedGuidedJournalQuestionSetId,
      isRequired: false,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) => base.copyWith(
      syncedPremadeGoalGuidedJournals: [dto as PremadeGoalGuidedJournalDto],
    ),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.premadeGoalGuidedJournalsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'GuidedJournalQuestionSet',
    dataSourceKey: GuidedJournalQuestionSetSourceFactory.dataSourceKey,
    sendsToServer: false,
    seedPendingRow: (h, id) async {},
    buildServerResponseDto: (id) => GuidedJournalQuestionSetDto(
      id: id,
      name: 'Weekly',
      questions: const ['Q1?'],
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) => base.copyWith(
      syncedGuidedJournalQuestionSets: [dto as GuidedJournalQuestionSetDto],
    ),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.guidedJournalQuestionSetsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'PremadeMonster',
    dataSourceKey: PremadeMonsterSourceFactory.dataSourceKey,
    sendsToServer: false,
    seedPendingRow: (h, id) async {},
    buildServerResponseDto: (id) => PremadeMonsterDto(
      id: id,
      name: 'Goblin',
      description: '',
      monsterClass: MonsterClassType.brawler,
      armorWeight: 1,
      strengthWeight: 1,
      intelligenceWeight: 1,
      speedWeight: 1,
      luckWeight: 1,
      vitalityWeight: 1,
      imagePath: '/m.png',
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedPremadeMonsters: [dto as PremadeMonsterDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.premadeMonstersTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'PremadeDungeon',
    dataSourceKey: PremadeDungeonSourceFactory.dataSourceKey,
    sendsToServer: false,
    seedPendingRow: (h, id) async {},
    buildServerResponseDto: (id) => PremadeDungeonDto(
      id: id,
      name: 'Dungeon',
      description: '',
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) =>
        base.copyWith(syncedPremadeDungeons: [dto as PremadeDungeonDto]),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.premadeDungeonsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'PremadeDungeonEncounter',
    dataSourceKey: PremadeDungeonEncounterSourceFactory.dataSourceKey,
    sendsToServer: false,
    seedPendingRow: (h, id) async {},
    buildServerResponseDto: (id) => PremadeDungeonEncounterDto(
      id: id,
      premadeDungeonId: SyncIntegrationTestHarness.kSeedPremadeDungeonId,
      sortOrder: 1,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) => base.copyWith(
      syncedPremadeDungeonEncounters: [dto as PremadeDungeonEncounterDto],
    ),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.premadeDungeonEncountersTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'PremadeDungeonMonster',
    dataSourceKey: PremadeDungeonMonsterSourceFactory.dataSourceKey,
    sendsToServer: false,
    seedPendingRow: (h, id) async {},
    buildServerResponseDto: (id) => PremadeDungeonMonsterDto(
      id: id,
      premadeDungeonEncounterId:
          SyncIntegrationTestHarness.kSeedPremadeDungeonEncounterId,
      premadeMonsterId: SyncIntegrationTestHarness.kSeedPremadeMonsterId,
      level: 1,
      position: 0,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) => base.copyWith(
      syncedPremadeDungeonMonsters: [dto as PremadeDungeonMonsterDto],
    ),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.premadeDungeonMonstersTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),

  EntityFlowCase(
    name: 'PremadeDungeonRequiredHabit',
    dataSourceKey: PremadeDungeonRequiredHabitSourceFactory.dataSourceKey,
    sendsToServer: false,
    seedPendingRow: (h, id) async {},
    buildServerResponseDto: (id) => PremadeDungeonRequiredHabitDto(
      id: id,
      premadeDungeonId: SyncIntegrationTestHarness.kSeedPremadeDungeonId,
      premadeHabitId: SyncIntegrationTestHarness.kSeedPremadeHabitId,
      createdAt: _seedCreatedAt,
      updatedAt: _responseUpdatedAt,
      isDeleted: false,
    ),
    installInResponse: (base, dto) => base.copyWith(
      syncedPremadeDungeonRequiredHabits: [
        dto as PremadeDungeonRequiredHabitDto,
      ],
    ),
    readRow: (h, id) async {
      final row = await (h.database.select(
        h.database.premadeDungeonRequiredHabitsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      return RowState(needsSync: row.needsSync, isDeleted: row.isDeleted);
    },
  ),
];
