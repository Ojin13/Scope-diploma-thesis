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
    h.setTime(DateTime(2026, 4, 6));
    await h.cloneTestGoal();

    h.setTime(DateTime(2026, 4, 8));
    await h.runAutoUnlock();
  });

  tearDown(() async => h.tearDown());

  group('Day completion', () {
    test('complete Day 1 marks it as completed', () async {
      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      final result = await h.completeGoal(day1!);
      expect(result, isA<Success<void>>());

      final updated = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      expect(updated!.isCompleted, isTrue);
    });

    test('cannot complete Day 2 before Day 1', () async {
      final day2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      final result = await h.completeGoal(day2!);

      expect(result, isA<Failure<void>>());
    });

    test('cannot complete Day 3 before Day 2', () async {
      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      await h.completeGoal(day1!);

      final day3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);
      final result = await h.completeGoal(day3!);
      expect(result, isA<Failure<void>>());
    });

    test('complete all 3 days → Week 1 auto-completes', () async {
      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      await h.completeGoal(day1!);

      final day2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      await h.completeGoal(day2!);

      final day3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);
      await h.completeGoal(day3!);

      final week1 = await h.findGoalByPremadeId(F.phase1Week1Id);
      expect(week1!.isCompleted, isTrue);
    });

    test('complete 2 of 3 days - Week does NOT auto-complete', () async {
      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      await h.completeGoal(day1!);

      final day2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      await h.completeGoal(day2!);

      final week1 = await h.findGoalByPremadeId(F.phase1Week1Id);
      expect(week1!.isCompleted, isFalse);
    });

    test('day completion does not duplicate existing next sibling', () async {
      final countBefore = await h.countAllGoals();

      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      await h.completeGoal(day1!);

      final countAfter = await h.countAllGoals();
      expect(countAfter, countBefore);
    });
  });
}
