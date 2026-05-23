import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/utils/mockable_date.dart';

import 'helpers/goal_integration_test_harness.dart';
import 'helpers/test_premade_goal_fixture.dart';

typedef F = TestPremadeGoalFixture;

void main() {
  late GoalIntegrationTestHarness h;

  setUp(() async {
    h = GoalIntegrationTestHarness();
    await h.setUp();
    h.setTime(DateTime(2026, 4, 6));
  });

  tearDown(() async => h.tearDown());

  group('Delete', () {
    test('delete goal mid-progress - only created goals removed', () async {
      await h.cloneTestGoal();
      expect(await h.countAllGoals(), 4);

      final root = await h.findGoalByPremadeId(F.rootId);
      await h.deleteGoal(root!);

      expect(await h.countAllGoals(), 0);
    });

    test('delete after partial completion - created goals removed', () async {
      await h.cloneTestGoal();
      h.setTime(DateTime(2026, 4, 8));
      await h.runAutoUnlock();

      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      await h.completeGoal(day1!);

      final root = await h.findGoalByPremadeId(F.rootId);
      await h.deleteGoal(root!);

      expect(await h.countAllGoals(), 0);
    });
  });

  group('Uncomplete', () {
    test('uncomplete Week 1 - Week 2 stays, Phase 1 not completed', () async {
      await h.cloneTestGoal();
      h.setTime(DateTime(2026, 4, 13));
      await h.runAutoUnlock();

      final d1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      await h.completeGoal(d1!);
      final d2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      await h.completeGoal(d2!);
      final d3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);
      await h.completeGoal(d3!);

      var week1 = await h.findGoalByPremadeId(F.phase1Week1Id);
      expect(week1!.isCompleted, isTrue);
      final week2 = await h.findGoalByPremadeId(F.phase1Week2Id);
      expect(week2, isNotNull);

      week1 = await h.findGoalByPremadeId(F.phase1Week1Id);
      await h.uncompleteGoal(week1!);

      week1 = await h.findGoalByPremadeId(F.phase1Week1Id);
      expect(week1!.isCompleted, isFalse);

      // Created subgoals are not rolled back.
      final week2After = await h.findGoalByPremadeId(F.phase1Week2Id);
      expect(week2After, isNotNull);

      final phase1 = await h.findGoalByPremadeId(F.phase1Id);
      expect(phase1!.isCompleted, isFalse);
    });

    test('uncomplete Phase 1 - Phase 2 stays, Root not completed', () async {
      await h.cloneTestGoal();
      h.setTime(DateTime(2026, 5, 6));
      await h.runAutoUnlock();

      final d1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      await h.completeGoal(d1!);
      final d2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      await h.completeGoal(d2!);
      final d3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);
      await h.completeGoal(d3!);

      h.setTime(MockableDate.localNow().add(const Duration(days: 1)));
      await h.runAutoUnlock();
      final w2d1 = await h.findGoalByPremadeId(F.phase1Week2Day1Id);
      await h.completeGoal(w2d1!);
      final w2d2 = await h.findGoalByPremadeId(F.phase1Week2Day2Id);
      await h.completeGoal(w2d2!);

      var phase1 = await h.findGoalByPremadeId(F.phase1Id);
      expect(phase1!.isCompleted, isTrue);
      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2, isNotNull);

      phase1 = await h.findGoalByPremadeId(F.phase1Id);
      await h.uncompleteGoal(phase1!);

      phase1 = await h.findGoalByPremadeId(F.phase1Id);
      expect(phase1!.isCompleted, isFalse);

      final phase2After = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2After, isNotNull);

      final root = await h.findGoalByPremadeId(F.rootId);
      expect(root!.isCompleted, isFalse);
    });
  });
}
