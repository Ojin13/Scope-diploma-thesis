import 'package:flutter_test/flutter_test.dart';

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
  });

  tearDown(() async => h.tearDown());

  group('Idempotency', () {
    test('auto-unlock runs twice - no duplicates', () async {
      h.setTime(DateTime(2026, 4, 8));
      await h.runAutoUnlock();
      final countFirst = await h.countAllGoals();

      await h.runAutoUnlock();
      final countSecond = await h.countAllGoals();

      expect(countSecond, countFirst);
    });

    test('complete Day 3 + auto-unlock: Week 2 created only once', () async {
      h.setTime(DateTime(2026, 4, 13));
      await h.runAutoUnlock();

      final d1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      await h.completeGoal(d1!);
      final d2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      await h.completeGoal(d2!);
      final d3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);
      await h.completeGoal(d3!);

      final countAfterComplete = await h.countAllGoals();

      await h.runAutoUnlock();
      final countAfterAutoUnlock = await h.countAllGoals();

      expect(countAfterAutoUnlock, countAfterComplete);
    });

    test('clone same premade goal twice - two separate trees', () async {
      final countFirst = await h.countAllGoals();

      await h.cloneTestGoal();
      final countSecond = await h.countAllGoals();

      expect(countSecond, countFirst * 2);
    });
  });
}
