import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';

import 'package:scope_core/layers/data/local/tables/goals/premade_goals_table.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeons_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class GoalsTable extends BaseTable {
  TextColumn get name => text()();
  TextColumn get description => text()();

  TextColumn get timePeriodId =>
      text().references(TimePeriodsTable, #id, initiallyDeferred: true)();
  TextColumn get categoryType => textEnum<GoalCategoryType>().nullable()();
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();
  TextColumn get imagePath => text().nullable()();
  TextColumn get parentGoalId =>
      text().nullable().references(GoalsTable, #id, initiallyDeferred: true)();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get started => dateTime()();

  // Optional. Falls back to the end of the time period if unset.
  DateTimeColumn get deadline => dateTime().nullable()();

  // True when sub-goals can be completed in any order.
  BoolColumn get allowUnorderedCompletion =>
      boolean().withDefault(const Constant(false))();

  // Structural container goal, has no name or rewards.
  BoolColumn get isContainer => boolean().withDefault(const Constant(false))();

  // Root goal created by the wizard for multi-period goals.
  BoolColumn get isRootParent => boolean().withDefault(const Constant(false))();

  // Encrypted, only meaningful on root goals.
  TextColumn get motivation => text().nullable()();

  // Encrypted, only meaningful on root goals.
  TextColumn get desiredOutcome => text().nullable()();

  // Root-only. Sub-goal rows always carry defaults and their values are
  // never read at runtime. Schedule logic resolves to the root via
  // GoalRepository.getRootGoalId. See
  // ReconcileRetrospectionNotificationsUseCase for the canonical read.
  BoolColumn get weeklyRetrospectionEnabled =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get monthlyRetrospectionEnabled =>
      boolean().withDefault(const Constant(false))();

  // Root-only. Same invariant as the retrospection toggles above.
  // Minutes since midnight for the reminder notification.
  IntColumn get reflectionReminderMinuteOfDay => integer().nullable()();

  // Template this goal was cloned from. onDelete setNull mirrors the
  // backend DeleteBehavior.SetNull on Goal.PremadeGoalId so removing a
  // template clears the reference instead of cascading into user data.
  TextColumn get premadeGoalId => text().nullable().references(
    PremadeGoalsTable,
    #id,
    initiallyDeferred: true,
    onDelete: KeyAction.setNull,
  )();

  // 0-indexed order among sibling sub-goals.
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  TextColumn get premadeDungeonId => text().nullable().references(
    PremadeDungeonsTable,
    #id,
    initiallyDeferred: true,
  )();

  static String parentGoalIdColumnKey = 'parent_goal_id';
  static String isCompletedColumnKey = 'is_completed';
  static String deadlineColumnKey = 'deadline';
}
