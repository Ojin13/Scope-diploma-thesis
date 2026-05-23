import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

// Self-contained goal hierarchy used by goal integration tests so they
// don't depend on production seed data.
class TestPremadeGoalFixture {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  static const rootId = 'test_pg_root';
  static const phase1Id = 'test_pg_phase1';
  static const phase1Week1Id = 'test_pg_phase1_w1';
  static const phase1Week2Id = 'test_pg_phase1_w2';
  static const phase1Week1Day1Id = 'test_pg_phase1_w1_d1';
  static const phase1Week1Day2Id = 'test_pg_phase1_w1_d2';
  static const phase1Week1Day3Id = 'test_pg_phase1_w1_d3';
  static const phase1Week2Day1Id = 'test_pg_phase1_w2_d1';
  static const phase1Week2Day2Id = 'test_pg_phase1_w2_d2';
  static const phase2Id = 'test_pg_phase2';
  static const phase3Id = 'test_pg_phase3';

  // Week with allowUnorderedCompletion=true plus three day children.
  static const unorderedWeekId = 'test_pg_unord_week';
  static const unorderedDay1Id = 'test_pg_unord_d1';
  static const unorderedDay2Id = 'test_pg_unord_d2';
  static const unorderedDay3Id = 'test_pg_unord_d3';
  static const unorderedDayCount = 3;

  static const rootTaskCount = 2;
  static const rootInfocardCount = 1;
  static const phase1InfocardCount = 1;
  static const phase1Week1DayCount = 3;
  static const phase1Week2DayCount = 2;
  static const phase1WeekCount = 2;
  static const phase2TaskCount = 3;
  static const phase2InfocardCount = 1;
  static const phase3TaskCount = 2;
  static const phaseCount = 3;

  static Future<void> seed(AppDatabase db) async {
    await _seedGoals(db);
    await _seedTasks(db);
    await _seedInfocards(db);
  }

  static Future<void> _seedGoals(AppDatabase db) async {
    final goals = <PremadeGoalsTableData>[
      PremadeGoalsTableData(
        id: rootId,
        name: 'Test Challenge',
        description: 'A test premade goal for integration tests.',
        difficulty: 1,
        timePeriodType: TimePeriodType.month,
        categoryType: GoalCategoryType.learning,
        allowUnorderedCompletion: false,
        isContainer: true,
        timePeriodOffset: 0,
        sortOrder: 0,
        numberOfUsers: 0,
        isDeleted: false,
        needsSync: false,
        createdAt: _ts,
        updatedAtUtc: _ts,
      ),

      _month(id: phase1Id, offset: 0, sort: 0, name: 'Phase 1'),

      _week(
        monthId: phase1Id,
        id: phase1Week1Id,
        offset: 0,
        sort: 0,
        name: 'Week A',
      ),

      _week(
        monthId: phase1Id,
        id: phase1Week2Id,
        offset: 1,
        sort: 1,
        name: 'Week B',
      ),

      _day(weekId: phase1Week1Id, id: phase1Week1Day1Id, offset: 0, sort: 0),
      _day(weekId: phase1Week1Id, id: phase1Week1Day2Id, offset: 1, sort: 1),
      _day(weekId: phase1Week1Id, id: phase1Week1Day3Id, offset: 2, sort: 2),

      _day(weekId: phase1Week2Id, id: phase1Week2Day1Id, offset: 0, sort: 0),
      _day(weekId: phase1Week2Id, id: phase1Week2Day2Id, offset: 1, sort: 1),

      _month(id: phase2Id, offset: 1, sort: 1, name: 'Phase 2'),

      _month(id: phase3Id, offset: 2, sort: 2, name: 'Phase 3'),

      PremadeGoalsTableData(
        id: unorderedWeekId,
        name: 'Unordered Week',
        description: '',
        difficulty: 1,
        timePeriodType: TimePeriodType.week,
        categoryType: GoalCategoryType.learning,
        allowUnorderedCompletion: true,
        isContainer: false,
        timePeriodOffset: 0,
        sortOrder: 0,
        numberOfUsers: 0,
        isDeleted: false,
        needsSync: false,
        createdAt: _ts,
        updatedAtUtc: _ts,
      ),
      _day(weekId: unorderedWeekId, id: unorderedDay1Id, offset: 0, sort: 0),
      _day(weekId: unorderedWeekId, id: unorderedDay2Id, offset: 1, sort: 1),
      _day(weekId: unorderedWeekId, id: unorderedDay3Id, offset: 2, sort: 2),
    ];

    for (final goal in goals) {
      await db.into(db.premadeGoalsTable).insert(goal);
    }
  }

  static Future<void> _seedTasks(AppDatabase db) async {
    final tasks = <PremadeTasksTableData>[
      _task(rootId, 'root_t1', 'Root task 1'),
      _task(rootId, 'root_t2', 'Root task 2', sortOrder: 1),

      _task(phase1Week1Day1Id, 'w1d1_t1', 'Week 1 Day 1 task'),
      _task(phase1Week1Day2Id, 'w1d2_t1', 'Week 1 Day 2 task'),
      _task(phase1Week1Day3Id, 'w1d3_t1', 'Week 1 Day 3 task'),

      _task(phase1Week2Day1Id, 'w2d1_t1', 'Week 2 Day 1 task'),
      _task(phase1Week2Day2Id, 'w2d2_t1', 'Week 2 Day 2 task'),

      _task(phase2Id, 'p2_t1', 'Phase 2 task 1'),
      _task(phase2Id, 'p2_t2', 'Phase 2 task 2', sortOrder: 1),
      _task(phase2Id, 'p2_t3', 'Phase 2 task 3', sortOrder: 2),

      _task(phase3Id, 'p3_t1', 'Phase 3 task 1'),
      _task(phase3Id, 'p3_t2', 'Phase 3 task 2', sortOrder: 1),

      _task(unorderedDay1Id, 'ud1_t1', 'Unordered Day 1 task'),
      _task(unorderedDay2Id, 'ud2_t1', 'Unordered Day 2 task'),
      _task(unorderedDay3Id, 'ud3_t1', 'Unordered Day 3 task'),
    ];

    for (final task in tasks) {
      await db.into(db.premadeTasksTable).insert(task);
    }
  }

  static Future<void> _seedInfocards(AppDatabase db) async {
    final infocards = <PremadeInfocardsTableData>[
      _infocard(rootId, 'root_ic1', 'Root infocard'),
      _infocard(phase1Id, 'p1_ic1', 'Phase 1 infocard'),
      _infocard(phase2Id, 'p2_ic1', 'Phase 2 infocard'),
    ];

    for (final infocard in infocards) {
      await db.into(db.premadeInfocardsTable).insert(infocard);
    }
  }

  static PremadeGoalsTableData _month({
    required String id,
    required int offset,
    required int sort,
    required String name,
  }) {
    return PremadeGoalsTableData(
      id: id,
      name: name,
      description: '',
      difficulty: 1,
      timePeriodType: TimePeriodType.month,
      categoryType: GoalCategoryType.learning,
      allowUnorderedCompletion: false,
      isContainer: false,
      timePeriodOffset: offset,
      sortOrder: sort,
      parentPremadeGoalId: rootId,
      numberOfUsers: 0,
      isDeleted: false,
      needsSync: false,
      createdAt: _ts,
      updatedAtUtc: _ts,
    );
  }

  static PremadeGoalsTableData _week({
    required String monthId,
    required String id,
    required int offset,
    required int sort,
    required String name,
  }) {
    return PremadeGoalsTableData(
      id: id,
      name: name,
      description: '',
      difficulty: 1,
      timePeriodType: TimePeriodType.week,
      categoryType: GoalCategoryType.learning,
      allowUnorderedCompletion: false,
      isContainer: false,
      timePeriodOffset: offset,
      sortOrder: sort,
      parentPremadeGoalId: monthId,
      numberOfUsers: 0,
      isDeleted: false,
      needsSync: false,
      createdAt: _ts,
      updatedAtUtc: _ts,
    );
  }

  static PremadeGoalsTableData _day({
    required String weekId,
    required String id,
    required int offset,
    required int sort,
  }) {
    return PremadeGoalsTableData(
      id: id,
      name: '',
      description: '',
      difficulty: 1,
      timePeriodType: TimePeriodType.day,
      categoryType: GoalCategoryType.learning,
      allowUnorderedCompletion: false,
      isContainer: false,
      timePeriodOffset: offset,
      sortOrder: sort,
      parentPremadeGoalId: weekId,
      numberOfUsers: 0,
      isDeleted: false,
      needsSync: false,
      createdAt: _ts,
      updatedAtUtc: _ts,
    );
  }

  static PremadeTasksTableData _task(
    String goalId,
    String suffix,
    String name, {
    int sortOrder = 0,
  }) {
    return PremadeTasksTableData(
      id: 'test_pt_$suffix',
      name: name,
      description: '',
      premadeGoalId: goalId,
      sortOrder: sortOrder,
      isDeleted: false,
      needsSync: false,
      createdAt: _ts,
      updatedAtUtc: _ts,
    );
  }

  static PremadeInfocardsTableData _infocard(
    String goalId,
    String suffix,
    String name,
  ) {
    return PremadeInfocardsTableData(
      id: 'test_pic_$suffix',
      name: name,
      content: 'Test infocard content.',
      premadeGoalId: goalId,
      sortOrder: 0,
      isDeleted: false,
      needsSync: false,
      createdAt: _ts,
      updatedAtUtc: _ts,
    );
  }
}
