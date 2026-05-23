import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';

import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeons_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class PremadeGoalsTable extends BaseTable {
  TextColumn get name => text()();
  TextColumn get description => text()();
  IntColumn get difficulty => integer()();

  TextColumn get timePeriodType => textEnum<TimePeriodType>()();
  TextColumn get categoryType => textEnum<GoalCategoryType>()();
  BoolColumn get allowUnorderedCompletion =>
      boolean().withDefault(const Constant(false))();
  TextColumn get bannerFilename => text().nullable()();
  TextColumn get imagePath => text().nullable()();
  IntColumn get numberOfUsers => integer().withDefault(const Constant(0))();
  TextColumn get parentPremadeGoalId => text().nullable().references(
    PremadeGoalsTable,
    #id,
    initiallyDeferred: true,
  )();

  // Structural container, has no name or rewards.
  BoolColumn get isContainer => boolean().withDefault(const Constant(false))();

  // Offset in units of this goal's timePeriodType, relative to the
  // parent. Ignored on root goals. A monthly sub-goal with offset 2
  // inside a yearly goal resolves to the third month.
  IntColumn get timePeriodOffset => integer().withDefault(const Constant(0))();

  // 0-indexed order among sibling sub-goals.
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  TextColumn get premadeDungeonId => text().nullable().references(
    PremadeDungeonsTable,
    #id,
    initiallyDeferred: true,
  )();
}
