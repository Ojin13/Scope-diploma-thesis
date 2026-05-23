import 'package:scope/app/sync/adapters/sync_adapter.dart';
import 'package:scope/app/sync/helpers/sync_changes_request_dto_builder.dart';
import 'package:scope/features/achievements/data/data_source_factories/user_achievement_source_factory.dart';
import 'package:scope/features/achievements/data/mappers/user_achievement_mapper.dart';
import 'package:scope/features/achievements/domain/models/user_achievement.dart';
import 'package:scope/features/adventure_board/data/data_source_factories/adventure_quest_monster_source_factory.dart';
import 'package:scope/features/adventure_board/data/data_source_factories/adventure_quest_source_factory.dart';
import 'package:scope/features/adventure_board/data/mappers/adventure_quest_mapper.dart';
import 'package:scope/features/adventure_board/data/mappers/adventure_quest_monster_mapper.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest_monster.dart';
import 'package:scope/features/arena/data/data_source_factories/arena_fight_source_factory.dart';
import 'package:scope/features/arena/data/mappers/arena_fight_mapper.dart';
import 'package:scope/features/arena/domain/models/arena_fight.dart';
import 'package:scope/features/battle/data/data_source_factories/dungeon_fight_source_factory.dart';
import 'package:scope/features/battle/data/mappers/dungeon_fight_mapper.dart';
import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope/features/checklist/data/data_source_factories/checklist_item_source_factory.dart';
import 'package:scope/features/checklist/data/mappers/checklist_item_mapper.dart';
import 'package:scope/features/checklist/domain/models/checklist_item.dart';
import 'package:scope/features/goals/data/data_source_factories/goal_habit_connector_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/goal_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/infocard_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_goal_guided_journal_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_goal_habit_connector_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_goal_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_infocard_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_task_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/task_goal_connector_source_factory.dart';
import 'package:scope/features/goals/data/mappers/goal_habit_connection_mapper.dart';
import 'package:scope/features/goals/data/mappers/goal_mapper.dart';
import 'package:scope/features/goals/data/mappers/infocard_mapper.dart';
import 'package:scope/features/goals/data/mappers/premade_goal_guided_journal_mapper.dart';
import 'package:scope/features/goals/data/mappers/premade_goal_habit_connection_mapper.dart';
import 'package:scope/features/goals/data/mappers/premade_goal_mapper.dart';
import 'package:scope/features/goals/data/mappers/premade_infocard_mapper.dart';
import 'package:scope/features/goals/data/mappers/premade_task_mapper.dart';
import 'package:scope/features/goals/data/mappers/task_goal_connection_mapper.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/goal_habit_connection.dart';
import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal_guided_journal.dart';
import 'package:scope/features/goals/domain/models/premade_goal_habit_connection.dart';
import 'package:scope/features/goals/domain/models/premade_infocard.dart';
import 'package:scope/features/goals/domain/models/premade_task.dart';
import 'package:scope/features/goals/domain/models/task_goal_connection.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_completion_log_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_completion_projection_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_interval_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_unit_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/premade_habit_source_factory.dart';
import 'package:scope/features/habits/data/mappers/habit_completion_log_mapper.dart';
import 'package:scope/features/habits/data/mappers/habit_completion_projection_mapper.dart';
import 'package:scope/features/habits/data/mappers/habit_interval_mapper.dart';
import 'package:scope/features/habits/data/mappers/habit_mapper.dart';
import 'package:scope/features/habits/data/mappers/habit_unit_mapper.dart';
import 'package:scope/features/habits/data/mappers/premade_habit_mapper.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_completion_projection.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/inventory/data/data_source_factories/equipped_item_source_factory.dart';
import 'package:scope/features/inventory/data/data_source_factories/inventory_source_factory.dart';
import 'package:scope/features/inventory/data/data_source_factories/item_instance_source_factory.dart';
import 'package:scope/features/inventory/data/mappers/equipped_item_mapper.dart';
import 'package:scope/features/inventory/data/mappers/inventory_mapper.dart';
import 'package:scope/features/inventory/data/mappers/item_instance_mapper.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/journal/data/data_source_factories/guided_journal_question_set_source_factory.dart';
import 'package:scope/features/journal/data/data_source_factories/journal_entry_source_factory.dart';
import 'package:scope/features/journal/data/mappers/guided_journal_question_set_mapper.dart';
import 'package:scope/features/journal/data/mappers/journal_entry_mapper.dart';
import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_encounter_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_monster_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_required_habit_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_monster_source_factory.dart';
import 'package:scope/features/monsters/data/mappers/premade_dungeon_encounter_mapper.dart';
import 'package:scope/features/monsters/data/mappers/premade_dungeon_mapper.dart';
import 'package:scope/features/monsters/data/mappers/premade_dungeon_monster_mapper.dart';
import 'package:scope/features/monsters/data/mappers/premade_dungeon_required_habit_mapper.dart';
import 'package:scope/features/monsters/data/mappers/premade_monster_mapper.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon_encounter.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon_monster.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon_required_habit.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope/features/projects/data/data_source_factories/project_source_factory.dart';
import 'package:scope/features/projects/data/mappers/project_mapper.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/shop/data/data_source_factories/daily_shop_item_source_factory.dart';
import 'package:scope/features/shop/data/mappers/daily_shop_item_mapper.dart';
import 'package:scope/features/shop/domain/models/daily_shop_item.dart';
import 'package:scope/features/soldiers/data/data_source_factories/soldier_source_factory.dart';
import 'package:scope/features/soldiers/data/mappers/soldier_mapper.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/tasks/data/data_source_factories/task_source_factory.dart';
import 'package:scope/features/tasks/data/mappers/task_mapper.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/wishlist/data/data_source_factories/wishlist_item_source_factory.dart';
import 'package:scope/features/wishlist/data/mappers/wishlist_item_mapper.dart';
import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope_core/layers/data/local/data_source_factories/time_period_source_factory.dart';
import 'package:scope_core/layers/data/local/data_source_factories/user_source_factory.dart';
import 'package:scope_core/layers/data/mappers/time_period_mapper.dart';
import 'package:scope_core/layers/data/mappers/user_mapper.dart';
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
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/services/logger_service.dart';
// ══════════════════════════════════════════════════════════════════════════════
// Task
// ══════════════════════════════════════════════════════════════════════════════

class TaskSyncAdapter extends TypedSyncAdapter<Task, TaskDto> {
  @override
  String get dataSourceKey => TaskSourceFactory.dataSourceKey;

  @override
  Future<List<TaskDto>> convertToDtos(
    List<Task> entities,
    EncryptionFunc encrypt,
  ) => Future.wait(
    entities.map((e) => e.toDto(encryptFunction: encrypt)),
  );

  @override
  Future<List<Task>> convertFromDtos(
    List<TaskDto> dtos,
    EncryptionFunc decrypt,
  ) => Future.wait(
    dtos.map((d) => TaskMapper.fromDto(d, decryptFunction: decrypt)),
  );

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedTasks;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.tasksForSync = List<TaskDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Time Period (no encryption)
// ══════════════════════════════════════════════════════════════════════════════

class TimePeriodSyncAdapter
    extends TypedSyncAdapter<TimePeriod, TimePeriodDto> {
  @override
  String get dataSourceKey => TimePeriodSourceFactory.dataSourceKey;

  @override
  Future<List<TimePeriodDto>> convertToDtos(
    List<TimePeriod> entities,
    EncryptionFunc encrypt,
  ) async => entities.map((e) => e.toDto()).toList();

  @override
  Future<List<TimePeriod>> convertFromDtos(
    List<TimePeriodDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(TimePeriodMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedTimePeriods;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.timePeriodsForSync = List<TimePeriodDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Habit Unit (with encryption)
// ══════════════════════════════════════════════════════════════════════════════

class HabitUnitSyncAdapter extends TypedSyncAdapter<HabitUnit, HabitUnitDto> {
  @override
  String get dataSourceKey => HabitUnitSourceFactory.dataSourceKey;

  @override
  Future<List<HabitUnitDto>> convertToDtos(
    List<HabitUnit> entities,
    EncryptionFunc encrypt,
  ) => Future.wait(
    entities.map(
      (e) => HabitUnitMapper.toDto(e, encryptFunction: encrypt),
    ),
  );

  @override
  Future<List<HabitUnit>> convertFromDtos(
    List<HabitUnitDto> dtos,
    EncryptionFunc decrypt,
  ) => Future.wait(
    dtos.map(
      (d) => HabitUnitMapper.fromDto(d, decryptFunction: decrypt),
    ),
  );

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedHabitUnits;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.habitUnitsForSync = List<HabitUnitDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Habit (with encryption)
// ══════════════════════════════════════════════════════════════════════════════

class HabitSyncAdapter extends TypedSyncAdapter<Habit, HabitDto> {
  @override
  String get dataSourceKey => HabitSourceFactory.dataSourceKey;

  @override
  Future<List<HabitDto>> convertToDtos(
    List<Habit> entities,
    EncryptionFunc encrypt,
  ) => Future.wait(
    entities.map(
      (e) => HabitMapper.toDto(e, encryptFunction: encrypt),
    ),
  );

  @override
  Future<List<Habit>> convertFromDtos(
    List<HabitDto> dtos,
    EncryptionFunc decrypt,
  ) => Future.wait(
    dtos.map(
      (d) => HabitMapper.fromDto(d, decryptFunction: decrypt),
    ),
  );

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedHabits;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.habitsForSync = List<HabitDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Habit Interval (encrypt on send, no decrypt on receive)
// ══════════════════════════════════════════════════════════════════════════════

class HabitIntervalSyncAdapter
    extends TypedSyncAdapter<HabitInterval, HabitIntervalDto> {
  @override
  String get dataSourceKey => HabitIntervalSourceFactory.dataSourceKey;

  @override
  Future<List<HabitIntervalDto>> convertToDtos(
    List<HabitInterval> entities,
    EncryptionFunc encrypt,
  ) => Future.wait(
    entities.map(
      (e) => HabitIntervalMapper.toDto(e, encryptFunction: encrypt),
    ),
  );

  @override
  Future<List<HabitInterval>> convertFromDtos(
    List<HabitIntervalDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(HabitIntervalMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedHabitIntervals;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.habitIntervalsForSync = List<HabitIntervalDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Habit Completion Log (with encryption)
// ══════════════════════════════════════════════════════════════════════════════

class HabitCompletionLogSyncAdapter
    extends TypedSyncAdapter<HabitCompletionLog, HabitCompletionLogDto> {
  @override
  String get dataSourceKey => HabitCompletionLogSourceFactory.dataSourceKey;

  @override
  Future<List<HabitCompletionLogDto>> convertToDtos(
    List<HabitCompletionLog> entities,
    EncryptionFunc encrypt,
  ) => Future.wait(
    entities.map(
      (e) => HabitCompletionLogMapper.toDto(e, encryptFunction: encrypt),
    ),
  );

  @override
  Future<List<HabitCompletionLog>> convertFromDtos(
    List<HabitCompletionLogDto> dtos,
    EncryptionFunc decrypt,
  ) => Future.wait(
    dtos.map(
      (d) => HabitCompletionLogMapper.fromDto(d, decryptFunction: decrypt),
    ),
  );

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedHabitCompletionLogs;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.habitCompletionLogsForSync = List<HabitCompletionLogDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Habit Completion Projection (no encryption - global data)
// ══════════════════════════════════════════════════════════════════════════════

class HabitCompletionProjectionSyncAdapter
    extends
        TypedSyncAdapter<
          HabitCompletionProjection,
          HabitCompletionProjectionDto
        > {
  @override
  String get dataSourceKey =>
      HabitCompletionProjectionSourceFactory.dataSourceKey;

  @override
  Future<List<HabitCompletionProjectionDto>> convertToDtos(
    List<HabitCompletionProjection> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(HabitCompletionProjectionMapper.toDto).toList();

  @override
  Future<List<HabitCompletionProjection>> convertFromDtos(
    List<HabitCompletionProjectionDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(HabitCompletionProjectionMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedHabitCompletionProjections;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.habitCompletionProjectionsForSync =
        List<HabitCompletionProjectionDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Soldier (no encryption)
// ══════════════════════════════════════════════════════════════════════════════

class SoldierSyncAdapter extends TypedSyncAdapter<Soldier, SoldierDto> {
  @override
  String get dataSourceKey => SoldierSourceFactory.dataSourceKey;

  @override
  Future<List<SoldierDto>> convertToDtos(
    List<Soldier> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(SoldierMapper.toDto).toList();

  @override
  Future<List<Soldier>> convertFromDtos(
    List<SoldierDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(SoldierMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedSoldiers;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.soldiersForSync = List<SoldierDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Journal Entry (with encryption)
// ══════════════════════════════════════════════════════════════════════════════

class JournalEntrySyncAdapter
    extends TypedSyncAdapter<JournalEntry, JournalEntryDto> {
  @override
  String get dataSourceKey => JournalEntrySourceFactory.dataSourceKey;

  @override
  Future<List<JournalEntryDto>> convertToDtos(
    List<JournalEntry> entities,
    EncryptionFunc encrypt,
  ) => Future.wait(
    entities.map((e) => e.toDto(encryptFunction: encrypt)),
  );

  @override
  Future<List<JournalEntry>> convertFromDtos(
    List<JournalEntryDto> dtos,
    EncryptionFunc decrypt,
  ) => Future.wait(
    dtos.map(
      (d) => JournalEntryMapper.fromDto(d, decryptFunction: decrypt),
    ),
  );

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedJournalEntries;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.journalEntriesForSync = List<JournalEntryDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Goal (with encryption)
// ══════════════════════════════════════════════════════════════════════════════

class GoalSyncAdapter extends TypedSyncAdapter<Goal, GoalDto> {
  @override
  String get dataSourceKey => GoalSourceFactory.dataSourceKey;

  @override
  Future<List<GoalDto>> convertToDtos(
    List<Goal> entities,
    EncryptionFunc encrypt,
  ) => Future.wait(
    entities.map(
      (e) => GoalMapper.toDto(e, encryptFunction: encrypt),
    ),
  );

  @override
  Future<List<Goal>> convertFromDtos(
    List<GoalDto> dtos,
    EncryptionFunc decrypt,
  ) => Future.wait(
    dtos.map(
      (d) => GoalMapper.fromDto(d, decryptFunction: decrypt),
    ),
  );

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedGoals;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.goalsForSync = List<GoalDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Project (with encryption)
// ══════════════════════════════════════════════════════════════════════════════

class ProjectSyncAdapter extends TypedSyncAdapter<Project, ProjectDto> {
  @override
  String get dataSourceKey => ProjectSourceFactory.dataSourceKey;

  @override
  Future<List<ProjectDto>> convertToDtos(
    List<Project> entities,
    EncryptionFunc encrypt,
  ) => Future.wait(
    entities.map(
      (e) => ProjectMapper.toDto(e, encryptFunction: encrypt),
    ),
  );

  @override
  Future<List<Project>> convertFromDtos(
    List<ProjectDto> dtos,
    EncryptionFunc decrypt,
  ) => Future.wait(
    dtos.map(
      (d) => ProjectMapper.fromDto(d, decryptFunction: decrypt),
    ),
  );

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedProjects;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.projectsForSync = List<ProjectDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Goal Habit Connector (no encryption - junction table)
// ══════════════════════════════════════════════════════════════════════════════

class GoalHabitConnectorSyncAdapter
    extends TypedSyncAdapter<GoalHabitConnection, GoalHabitConnectorDto> {
  @override
  String get dataSourceKey => GoalHabitConnectorSourceFactory.dataSourceKey;

  @override
  Future<List<GoalHabitConnectorDto>> convertToDtos(
    List<GoalHabitConnection> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(GoalHabitConnectionMapper.toDto).toList();

  @override
  Future<List<GoalHabitConnection>> convertFromDtos(
    List<GoalHabitConnectorDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(GoalHabitConnectionMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedGoalHabitConnectors;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.goalHabitConnectorsForSync = List<GoalHabitConnectorDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Task Goal Connector (no encryption - junction table)
// ══════════════════════════════════════════════════════════════════════════════

class TaskGoalConnectorSyncAdapter
    extends TypedSyncAdapter<TaskGoalConnection, TaskGoalConnectorDto> {
  @override
  String get dataSourceKey => TaskGoalConnectorSourceFactory.dataSourceKey;

  @override
  Future<List<TaskGoalConnectorDto>> convertToDtos(
    List<TaskGoalConnection> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(TaskGoalConnectionMapper.toDto).toList();

  @override
  Future<List<TaskGoalConnection>> convertFromDtos(
    List<TaskGoalConnectorDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(TaskGoalConnectionMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedTaskGoalConnectors;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.taskGoalConnectorsForSync = List<TaskGoalConnectorDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Premade Habit (receive-only, no encryption - global data)
// ══════════════════════════════════════════════════════════════════════════════

class PremadeHabitSyncAdapter
    extends TypedSyncAdapter<PremadeHabit, PremadeHabitDto> {
  @override
  String get dataSourceKey => PremadeHabitSourceFactory.dataSourceKey;

  @override
  bool get sendsToServer => false;

  @override
  Future<List<PremadeHabitDto>> convertToDtos(
    List<PremadeHabit> entities,
    EncryptionFunc encrypt,
  ) async => [];

  @override
  Future<List<PremadeHabit>> convertFromDtos(
    List<PremadeHabitDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(PremadeHabitMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedPremadeHabits;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {}
}

// ══════════════════════════════════════════════════════════════════════════════
// Premade Goal (receive-only, no encryption - global data)
// ══════════════════════════════════════════════════════════════════════════════

class PremadeGoalSyncAdapter
    extends TypedSyncAdapter<PremadeGoal, PremadeGoalDto> {
  @override
  String get dataSourceKey => PremadeGoalSourceFactory.dataSourceKey;

  @override
  bool get sendsToServer => false;

  @override
  Future<List<PremadeGoalDto>> convertToDtos(
    List<PremadeGoal> entities,
    EncryptionFunc encrypt,
  ) async => [];

  @override
  Future<List<PremadeGoal>> convertFromDtos(
    List<PremadeGoalDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(PremadeGoalMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedPremadeGoals;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {}
}

// ══════════════════════════════════════════════════════════════════════════════
// Premade Task (receive-only, no encryption - global data)
// ══════════════════════════════════════════════════════════════════════════════

class PremadeTaskSyncAdapter
    extends TypedSyncAdapter<PremadeTask, PremadeTaskDto> {
  @override
  String get dataSourceKey => PremadeTaskSourceFactory.dataSourceKey;

  @override
  bool get sendsToServer => false;

  @override
  Future<List<PremadeTaskDto>> convertToDtos(
    List<PremadeTask> entities,
    EncryptionFunc encrypt,
  ) async => [];

  @override
  Future<List<PremadeTask>> convertFromDtos(
    List<PremadeTaskDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(PremadeTaskMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedPremadeTasks;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {}
}

// ══════════════════════════════════════════════════════════════════════════════
// Premade Goal Habit Connector (receive-only, no encryption - global data)
// ══════════════════════════════════════════════════════════════════════════════

class PremadeGoalHabitConnectorSyncAdapter
    extends
        TypedSyncAdapter<
          PremadeGoalHabitConnection,
          PremadeGoalHabitConnectorDto
        > {
  @override
  String get dataSourceKey =>
      PremadeGoalHabitConnectorSourceFactory.dataSourceKey;

  @override
  bool get sendsToServer => false;

  @override
  Future<List<PremadeGoalHabitConnectorDto>> convertToDtos(
    List<PremadeGoalHabitConnection> entities,
    EncryptionFunc encrypt,
  ) async => [];

  @override
  Future<List<PremadeGoalHabitConnection>> convertFromDtos(
    List<PremadeGoalHabitConnectorDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(PremadeGoalHabitConnectionMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedPremadeGoalHabitConnectors;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {}
}

// ══════════════════════════════════════════════════════════════════════════════
// Premade Infocard (receive-only, no encryption - global data)
// ══════════════════════════════════════════════════════════════════════════════

class PremadeInfocardSyncAdapter
    extends TypedSyncAdapter<PremadeInfocard, PremadeInfocardDto> {
  @override
  String get dataSourceKey => PremadeInfocardSourceFactory.dataSourceKey;

  @override
  bool get sendsToServer => false;

  @override
  Future<List<PremadeInfocardDto>> convertToDtos(
    List<PremadeInfocard> entities,
    EncryptionFunc encrypt,
  ) async => [];

  @override
  Future<List<PremadeInfocard>> convertFromDtos(
    List<PremadeInfocardDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(PremadeInfocardMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedPremadeInfocards;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {}
}

// ══════════════════════════════════════════════════════════════════════════════
// Infocard (two-way sync, encrypted)
// ══════════════════════════════════════════════════════════════════════════════

class InfocardSyncAdapter extends TypedSyncAdapter<Infocard, InfocardDto> {
  @override
  String get dataSourceKey => InfocardSourceFactory.dataSourceKey;

  @override
  Future<List<InfocardDto>> convertToDtos(
    List<Infocard> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(InfocardMapper.toDto).toList();

  @override
  Future<List<Infocard>> convertFromDtos(
    List<InfocardDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(InfocardMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedInfocards;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) => builder.infocardsForSync = dtos.cast<InfocardDto>();
}

// ══════════════════════════════════════════════════════════════════════════════
// Guided Journal Question Set (receive-only, no encryption - global data)
// ══════════════════════════════════════════════════════════════════════════════

class GuidedJournalQuestionSetSyncAdapter
    extends
        TypedSyncAdapter<
          GuidedJournalQuestionSet,
          GuidedJournalQuestionSetDto
        > {
  @override
  String get dataSourceKey =>
      GuidedJournalQuestionSetSourceFactory.dataSourceKey;

  @override
  bool get sendsToServer => false;

  @override
  Future<List<GuidedJournalQuestionSetDto>> convertToDtos(
    List<GuidedJournalQuestionSet> entities,
    EncryptionFunc encrypt,
  ) async => [];

  @override
  Future<List<GuidedJournalQuestionSet>> convertFromDtos(
    List<GuidedJournalQuestionSetDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(GuidedJournalQuestionSetMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedGuidedJournalQuestionSets;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {}
}

// ══════════════════════════════════════════════════════════════════════════════
// Premade Goal Guided Journal (receive-only, no encryption - global data)
// ══════════════════════════════════════════════════════════════════════════════

class PremadeGoalGuidedJournalSyncAdapter
    extends
        TypedSyncAdapter<
          PremadeGoalGuidedJournal,
          PremadeGoalGuidedJournalDto
        > {
  @override
  String get dataSourceKey =>
      PremadeGoalGuidedJournalSourceFactory.dataSourceKey;

  @override
  bool get sendsToServer => false;

  @override
  Future<List<PremadeGoalGuidedJournalDto>> convertToDtos(
    List<PremadeGoalGuidedJournal> entities,
    EncryptionFunc encrypt,
  ) async => [];

  @override
  Future<List<PremadeGoalGuidedJournal>> convertFromDtos(
    List<PremadeGoalGuidedJournalDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(PremadeGoalGuidedJournalMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedPremadeGoalGuidedJournals;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {}
}

// ══════════════════════════════════════════════════════════════════════════════
// User (receive-only, no encryption)
// ══════════════════════════════════════════════════════════════════════════════

// ══════════════════════════════════════════════════════════════════════════════
// Checklist Item (no encryption)
// ══════════════════════════════════════════════════════════════════════════════

class ChecklistItemSyncAdapter
    extends TypedSyncAdapter<ChecklistItem, ChecklistItemDto> {
  @override
  String get dataSourceKey => ChecklistItemSourceFactory.dataSourceKey;

  @override
  Future<List<ChecklistItemDto>> convertToDtos(
    List<ChecklistItem> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(ChecklistItemMapper.toDto).toList();

  @override
  Future<List<ChecklistItem>> convertFromDtos(
    List<ChecklistItemDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(ChecklistItemMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedChecklistItems;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.checklistItemsForSync = List<ChecklistItemDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// User Achievement (no encryption)
// ══════════════════════════════════════════════════════════════════════════════

class UserAchievementSyncAdapter
    extends TypedSyncAdapter<UserAchievement, UserAchievementDto> {
  @override
  String get dataSourceKey => UserAchievementSourceFactory.dataSourceKey;

  @override
  Future<List<UserAchievementDto>> convertToDtos(
    List<UserAchievement> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(UserAchievementMapper.toDto).toList();

  @override
  Future<List<UserAchievement>> convertFromDtos(
    List<UserAchievementDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(UserAchievementMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedUserAchievements;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.userAchievementsForSync = List<UserAchievementDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// User
// ══════════════════════════════════════════════════════════════════════════════

class UserSyncAdapter extends TypedSyncAdapter<AppUser, UserDto> {
  @override
  String get dataSourceKey => UserSourceFactory.dataSourceKey;

  @override
  bool get sendsToServer => false;

  @override
  List<AppUser> applyFilter(List<AppUser> entities) => const [];

  @override
  Future<List<UserDto>> convertToDtos(
    List<AppUser> entities,
    EncryptionFunc encrypt,
  ) async => const [];

  @override
  Future<List<AppUser>> convertFromDtos(
    List<UserDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(UserMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedUsers;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    // User data is no longer sent via sync - dedicated endpoints handle updates.
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Item Instance (two-way sync, no encryption)
// ══════════════════════════════════════════════════════════════════════════════

class ItemInstanceSyncAdapter
    extends TypedSyncAdapter<ItemInstance, ItemInstanceDto> {
  @override
  String get dataSourceKey => ItemInstanceSourceFactory.dataSourceKey;

  @override
  Future<List<ItemInstanceDto>> convertToDtos(
    List<ItemInstance> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(ItemInstanceMapper.toDto).toList();

  @override
  Future<List<ItemInstance>> convertFromDtos(
    List<ItemInstanceDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(ItemInstanceMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedItemInstances;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.itemInstancesForSync = List<ItemInstanceDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// EquippedItem (two-way sync, no encryption)
// ══════════════════════════════════════════════════════════════════════════════

class EquippedItemSyncAdapter
    extends TypedSyncAdapter<EquippedItem, EquippedItemDto> {
  @override
  String get dataSourceKey => EquippedItemSourceFactory.dataSourceKey;

  @override
  Future<List<EquippedItemDto>> convertToDtos(
    List<EquippedItem> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(EquippedItemMapper.toDto).toList();

  @override
  Future<List<EquippedItem>> convertFromDtos(
    List<EquippedItemDto> dtos,
    EncryptionFunc decrypt,
  ) async {
    if (dtos.isNotEmpty) {
      final summary = dtos
          .map(
            (d) =>
                'id=${d.id} slot=${d.slot.name} '
                'instanceId=${d.itemInstanceId} isDeleted=${d.isDeleted}',
          )
          .join('; ');
      LoggerService.logDebug(
        'EquippedItemSyncAdapter: received ${dtos.length} from server '
        '[$summary]',
      );
    }
    return dtos.map(EquippedItemMapper.fromDto).toList();
  }

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedEquippedItems;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.equippedItemsForSync = List<EquippedItemDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// PremadeMonster (receive-only, no encryption - global data)
// ══════════════════════════════════════════════════════════════════════════════

class PremadeMonsterSyncAdapter
    extends TypedSyncAdapter<PremadeMonster, PremadeMonsterDto> {
  @override
  String get dataSourceKey => PremadeMonsterSourceFactory.dataSourceKey;

  @override
  bool get sendsToServer => false;

  @override
  Future<List<PremadeMonsterDto>> convertToDtos(
    List<PremadeMonster> entities,
    EncryptionFunc encrypt,
  ) async => [];

  @override
  Future<List<PremadeMonster>> convertFromDtos(
    List<PremadeMonsterDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(PremadeMonsterMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedPremadeMonsters;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {}
}

// ══════════════════════════════════════════════════════════════════════════════
// PremadeDungeonEncounter (receive-only, no encryption - global data)
// ══════════════════════════════════════════════════════════════════════════════

class PremadeDungeonEncounterSyncAdapter
    extends
        TypedSyncAdapter<PremadeDungeonEncounter, PremadeDungeonEncounterDto> {
  @override
  String get dataSourceKey =>
      PremadeDungeonEncounterSourceFactory.dataSourceKey;

  @override
  bool get sendsToServer => false;

  @override
  Future<List<PremadeDungeonEncounterDto>> convertToDtos(
    List<PremadeDungeonEncounter> entities,
    EncryptionFunc encrypt,
  ) async => [];

  @override
  Future<List<PremadeDungeonEncounter>> convertFromDtos(
    List<PremadeDungeonEncounterDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(PremadeDungeonEncounterMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedPremadeDungeonEncounters;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {}
}

// ══════════════════════════════════════════════════════════════════════════════
// PremadeDungeonMonster (receive-only, no encryption - global data)
// ══════════════════════════════════════════════════════════════════════════════

class PremadeDungeonMonsterSyncAdapter
    extends TypedSyncAdapter<PremadeDungeonMonster, PremadeDungeonMonsterDto> {
  @override
  String get dataSourceKey => PremadeDungeonMonsterSourceFactory.dataSourceKey;

  @override
  bool get sendsToServer => false;

  @override
  Future<List<PremadeDungeonMonsterDto>> convertToDtos(
    List<PremadeDungeonMonster> entities,
    EncryptionFunc encrypt,
  ) async => [];

  @override
  Future<List<PremadeDungeonMonster>> convertFromDtos(
    List<PremadeDungeonMonsterDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(PremadeDungeonMonsterMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedPremadeDungeonMonsters;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {}
}

// ══════════════════════════════════════════════════════════════════════════════
// PremadeDungeon (receive-only, no encryption - global data)
// ══════════════════════════════════════════════════════════════════════════════

class PremadeDungeonSyncAdapter
    extends TypedSyncAdapter<PremadeDungeon, PremadeDungeonDto> {
  @override
  String get dataSourceKey => PremadeDungeonSourceFactory.dataSourceKey;

  @override
  bool get sendsToServer => false;

  @override
  Future<List<PremadeDungeonDto>> convertToDtos(
    List<PremadeDungeon> entities,
    EncryptionFunc encrypt,
  ) async => [];

  @override
  Future<List<PremadeDungeon>> convertFromDtos(
    List<PremadeDungeonDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(PremadeDungeonMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedPremadeDungeons;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {}
}

// ══════════════════════════════════════════════════════════════════════════════
// DailyShopItem (two-way sync, no encryption - daily shop offerings)
// ══════════════════════════════════════════════════════════════════════════════

class DailyShopItemSyncAdapter
    extends TypedSyncAdapter<DailyShopItem, DailyShopItemDto> {
  @override
  String get dataSourceKey => DailyShopItemSourceFactory.dataSourceKey;

  @override
  Future<List<DailyShopItemDto>> convertToDtos(
    List<DailyShopItem> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(DailyShopItemMapper.toDto).toList();

  @override
  Future<List<DailyShopItem>> convertFromDtos(
    List<DailyShopItemDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(DailyShopItemMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedDailyShopItems;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.dailyShopItemsForSync = List<DailyShopItemDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// WishlistItem (two-way sync, no encryption - custom wishlist items)
// ══════════════════════════════════════════════════════════════════════════════

class WishlistItemSyncAdapter
    extends TypedSyncAdapter<WishlistItem, WishlistItemDto> {
  @override
  String get dataSourceKey => WishlistItemSourceFactory.dataSourceKey;

  @override
  Future<List<WishlistItemDto>> convertToDtos(
    List<WishlistItem> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(WishlistItemMapper.toDto).toList();

  @override
  Future<List<WishlistItem>> convertFromDtos(
    List<WishlistItemDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(WishlistItemMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedWishlistItems;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.wishlistItemsForSync = List<WishlistItemDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// InventoryEntry (two-way sync, no encryption)
// ══════════════════════════════════════════════════════════════════════════════

class InventorySyncAdapter
    extends TypedSyncAdapter<InventoryEntry, InventoryEntryDto> {
  @override
  String get dataSourceKey => InventorySourceFactory.dataSourceKey;

  @override
  Future<List<InventoryEntryDto>> convertToDtos(
    List<InventoryEntry> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(InventoryMapper.toDto).toList();

  @override
  Future<List<InventoryEntry>> convertFromDtos(
    List<InventoryEntryDto> dtos,
    EncryptionFunc decrypt,
  ) async {
    if (dtos.isNotEmpty) {
      final summary = dtos
          .map(
            (d) =>
                'id=${d.id} instanceId=${d.itemId} '
                'isDeleted=${d.isDeleted}',
          )
          .join('; ');
      LoggerService.logDebug(
        'InventorySyncAdapter: received ${dtos.length} from server '
        '[$summary]',
      );
    }
    return dtos.map(InventoryMapper.fromDto).toList();
  }

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedInventoryEntries;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.inventoryEntriesForSync = List<InventoryEntryDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// AdventureQuest (two-way sync, no encryption)
// ══════════════════════════════════════════════════════════════════════════════

class AdventureQuestSyncAdapter
    extends TypedSyncAdapter<AdventureQuest, AdventureQuestDto> {
  @override
  String get dataSourceKey => AdventureQuestSourceFactory.dataSourceKey;

  @override
  Future<List<AdventureQuestDto>> convertToDtos(
    List<AdventureQuest> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(AdventureQuestMapper.toDto).toList();

  @override
  Future<List<AdventureQuest>> convertFromDtos(
    List<AdventureQuestDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(AdventureQuestMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedAdventureQuests;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.adventureQuestsForSync = List<AdventureQuestDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// AdventureQuestMonster (two-way sync, no encryption - quest monster instances)
// ══════════════════════════════════════════════════════════════════════════════

class AdventureQuestMonsterSyncAdapter
    extends TypedSyncAdapter<AdventureQuestMonster, AdventureQuestMonsterDto> {
  @override
  String get dataSourceKey => AdventureQuestMonsterSourceFactory.dataSourceKey;

  @override
  Future<List<AdventureQuestMonsterDto>> convertToDtos(
    List<AdventureQuestMonster> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(AdventureQuestMonsterMapper.toDto).toList();

  @override
  Future<List<AdventureQuestMonster>> convertFromDtos(
    List<AdventureQuestMonsterDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(AdventureQuestMonsterMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedAdventureQuestMonsters;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.adventureQuestMonstersForSync = List<AdventureQuestMonsterDto>.from(
      dtos,
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// ArenaFight (two-way sync, no encryption)
// ══════════════════════════════════════════════════════════════════════════════

class ArenaFightSyncAdapter
    extends TypedSyncAdapter<ArenaFight, ArenaFightDto> {
  @override
  String get dataSourceKey => ArenaFightSourceFactory.dataSourceKey;

  @override
  Future<List<ArenaFightDto>> convertToDtos(
    List<ArenaFight> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(ArenaFightMapper.toDto).toList();

  @override
  Future<List<ArenaFight>> convertFromDtos(
    List<ArenaFightDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(ArenaFightMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedArenaFights;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.arenaFightsForSync = List<ArenaFightDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// DungeonFight (two-way sync, no encryption - battle records)
// ══════════════════════════════════════════════════════════════════════════════

class DungeonFightSyncAdapter
    extends TypedSyncAdapter<DungeonFight, DungeonFightDto> {
  @override
  String get dataSourceKey => DungeonFightSourceFactory.dataSourceKey;

  @override
  Future<List<DungeonFightDto>> convertToDtos(
    List<DungeonFight> entities,
    EncryptionFunc encrypt,
  ) async => entities.map(DungeonFightMapper.toDto).toList();

  @override
  Future<List<DungeonFight>> convertFromDtos(
    List<DungeonFightDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(DungeonFightMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedDungeonFights;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {
    builder.dungeonFightsForSync = List<DungeonFightDto>.from(dtos);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// PremadeDungeonRequiredHabit (receive-only, no encryption - global data)
// ══════════════════════════════════════════════════════════════════════════════

class PremadeDungeonRequiredHabitSyncAdapter
    extends
        TypedSyncAdapter<
          PremadeDungeonRequiredHabit,
          PremadeDungeonRequiredHabitDto
        > {
  @override
  String get dataSourceKey =>
      PremadeDungeonRequiredHabitSourceFactory.dataSourceKey;

  @override
  bool get sendsToServer => false;

  @override
  Future<List<PremadeDungeonRequiredHabitDto>> convertToDtos(
    List<PremadeDungeonRequiredHabit> entities,
    EncryptionFunc encrypt,
  ) async => [];

  @override
  Future<List<PremadeDungeonRequiredHabit>> convertFromDtos(
    List<PremadeDungeonRequiredHabitDto> dtos,
    EncryptionFunc decrypt,
  ) async => dtos.map(PremadeDungeonRequiredHabitMapper.fromDto).toList();

  @override
  List<Object> extractFromResponse(SyncResponseDto response) =>
      response.syncedPremadeDungeonRequiredHabits;

  @override
  void contributeToRequestDto(
    SyncChangesRequestDtoBuilder builder,
    List<Object> dtos,
  ) {}
}
