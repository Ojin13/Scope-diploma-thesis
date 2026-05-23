import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

import 'helpers/goal_integration_test_harness.dart';
import 'helpers/test_premade_goal_fixture.dart';

typedef F = TestPremadeGoalFixture;

void main() {
  late GoalIntegrationTestHarness h;

  setUp(() async {
    h = GoalIntegrationTestHarness();
    await h.setUp();
  });

  tearDown(() async => h.tearDown());

  group('Clone flow', () {
    test('clone on Monday creates Root + Phase 1 + Week 1 + Day 1', () async {
      h.setTime(DateTime(2026, 4, 6));
      final result = await h.cloneTestGoal();
      expect(result, isA<Success<void>>());

      expect(await h.findGoalByPremadeId(F.rootId), isNotNull);
      expect(await h.findGoalByPremadeId(F.phase1Id), isNotNull);
      expect(await h.findGoalByPremadeId(F.phase1Week1Id), isNotNull);
      expect(await h.findGoalByPremadeId(F.phase1Week1Day1Id), isNotNull);

      expect(await h.countAllGoals(), 4);
    });

    test('clone on Friday: Day 1 = Friday, Week = that Monday', () async {
      h.setTime(DateTime(2026, 4, 10));
      await h.cloneTestGoal();

      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      expect(day1!.timePeriod.timeValue, DateTime(2026, 4, 10));

      final week1 = await h.findGoalByPremadeId(F.phase1Week1Id);
      expect(week1!.timePeriod.timeValue, DateTime(2026, 4, 6));
    });

    test('clone on Sunday: Day 1 = Sunday', () async {
      h.setTime(DateTime(2026, 4, 12));
      await h.cloneTestGoal();

      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      expect(day1!.timePeriod.timeValue, DateTime(2026, 4, 12));
    });

    test('root tasks and infocard created', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      final root = await h.findGoalByPremadeId(F.rootId);
      final tasks = root!.connectedTasks.where((t) => !t.isDeleted).toList();
      expect(tasks, hasLength(F.rootTaskCount));
      expect(root.connectedInfocards, hasLength(F.rootInfocardCount));
    });

    test('Phase 1 infocard created', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      final phase1 = await h.findGoalByPremadeId(F.phase1Id);
      expect(phase1!.connectedInfocards, hasLength(F.phase1InfocardCount));
    });

    test('Day 1 has exactly 1 task', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      final tasks = day1!.connectedTasks.where((t) => !t.isDeleted).toList();
      expect(tasks, hasLength(1));
      expect(tasks.first.name, 'Week 1 Day 1 task');
    });

    test(
      'nothing else created - Phase 2, 3, Week 2, Days 2-3 absent',
      () async {
        h.setTime(DateTime(2026, 4, 6));
        await h.cloneTestGoal();

        expect(await h.findGoalByPremadeId(F.phase2Id), isNull);
        expect(await h.findGoalByPremadeId(F.phase3Id), isNull);
        expect(await h.findGoalByPremadeId(F.phase1Week2Id), isNull);
        expect(await h.findGoalByPremadeId(F.phase1Week1Day2Id), isNull);
        expect(await h.findGoalByPremadeId(F.phase1Week1Day3Id), isNull);
      },
    );

    test('cascade depth: Root → Phase 1 → Week 1 → Day 1', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      final root = await h.findGoalByPremadeId(F.rootId);
      expect(root!.subGoals, hasLength(1));

      final phase1 = root.subGoals.first;
      expect(phase1.premadeGoalId, F.phase1Id);
      expect(phase1.subGoals, hasLength(1));

      final week1 = phase1.subGoals.first;
      expect(week1.premadeGoalId, F.phase1Week1Id);
      expect(week1.subGoals, hasLength(1));

      final day1 = week1.subGoals.first;
      expect(day1.premadeGoalId, F.phase1Week1Day1Id);
      expect(day1.subGoals, isEmpty);
    });

    test('goal fields set correctly on each level', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      final root = await h.findGoalByPremadeId(F.rootId);
      expect(root!.isContainer, isTrue);
      expect(root.allowUnorderedCompletion, isFalse);
      expect(root.isCompleted, isFalse);
      expect(root.started, DateTime(2026, 4, 6));
      expect(root.timePeriod.timePeriodType, TimePeriodType.month);
      expect(root.timePeriod.timeValue, DateTime(2026, 4));

      final phase1 = await h.findGoalByPremadeId(F.phase1Id);
      expect(phase1!.isContainer, isFalse);
      expect(phase1.allowUnorderedCompletion, isFalse);
      expect(phase1.sortOrder, 0);
      expect(phase1.premadeGoalId, F.phase1Id);
      expect(phase1.parentGoal, isNotNull);

      final week1 = await h.findGoalByPremadeId(F.phase1Week1Id);
      expect(week1!.timePeriod.timePeriodType, TimePeriodType.week);
      expect(week1.sortOrder, 0);

      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      expect(day1!.timePeriod.timePeriodType, TimePeriodType.day);
      expect(day1.sortOrder, 0);
    });
  });
}
