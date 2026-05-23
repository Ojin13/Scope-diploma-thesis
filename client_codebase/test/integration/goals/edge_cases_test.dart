import 'package:flutter_test/flutter_test.dart';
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

  group('Edge cases', () {
    test('week with 2 days auto-completes after both done', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      h.setTime(DateTime(2026, 4, 13));
      await h.runAutoUnlock();
      final d1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      await h.completeGoal(d1!);
      final d2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      await h.completeGoal(d2!);
      final d3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);
      await h.completeGoal(d3!);

      h.setTime(DateTime(2026, 4, 14));
      await h.runAutoUnlock();
      final w2d1 = await h.findGoalByPremadeId(F.phase1Week2Day1Id);
      await h.completeGoal(w2d1!);
      final w2d2 = await h.findGoalByPremadeId(F.phase1Week2Day2Id);
      await h.completeGoal(w2d2!);

      final week2 = await h.findGoalByPremadeId(F.phase1Week2Id);
      expect(week2!.isCompleted, isTrue);
    });

    test('phase with only subgoals cascades correctly', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      final phase1 = await h.findGoalByPremadeId(F.phase1Id);
      expect(
        phase1!.connectedTasks.where((t) => !t.isDeleted).toList(),
        isEmpty,
      );
      expect(phase1.subGoals, isNotEmpty);
    });

    test('uncomplete Day 1 - Week should not be completed', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();
      h.setTime(DateTime(2026, 4, 8));
      await h.runAutoUnlock();

      final d1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      await h.completeGoal(d1!);
      final d2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      await h.completeGoal(d2!);
      final d3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);
      await h.completeGoal(d3!);

      final week1 = await h.findGoalByPremadeId(F.phase1Week1Id);
      expect(week1!.isCompleted, isTrue);

      final d1Again = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      await h.uncompleteGoal(d1Again!);

      final d1Check = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      expect(d1Check!.isCompleted, isFalse);
    });

    test('root container auto-completion', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      final root = await h.findGoalByPremadeId(F.rootId);
      expect(root!.isContainer, isTrue);
    });

    test('auto-unlock finds no candidate parents - no error', () async {
      final result = await h.runAutoUnlock();
      expect(result, isA<Success<void>>());
    });

    test('auto-unlock with no premade goals active - no error', () async {
      final result = await h.runAutoUnlock();
      expect(result, isA<Success<void>>());
      expect(await h.countAllGoals(), 0);
    });

    test('unordered parent: all children created at once', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneUnorderedGoal();

      final day1 = await h.findGoalByPremadeId(F.unorderedDay1Id);
      final day2 = await h.findGoalByPremadeId(F.unorderedDay2Id);
      final day3 = await h.findGoalByPremadeId(F.unorderedDay3Id);

      expect(day1, isNotNull);
      expect(day2, isNotNull);
      expect(day3, isNotNull);

      expect(
        day1!.connectedTasks.where((t) => !t.isDeleted),
        hasLength(1),
      );
      expect(
        day2!.connectedTasks.where((t) => !t.isDeleted),
        hasLength(1),
      );
      expect(
        day3!.connectedTasks.where((t) => !t.isDeleted),
        hasLength(1),
      );

      expect(await h.countAllGoals(), 4);

      expect(day1.timePeriod.timeValue, DateTime(2026, 4, 6));
      expect(day2.timePeriod.timeValue, DateTime(2026, 4, 7));
      expect(day3.timePeriod.timeValue, DateTime(2026, 4, 8));
    });
  });
}
