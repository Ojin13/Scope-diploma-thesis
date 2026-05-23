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

  group('Day auto-unlock', () {
    test('Day 2 unlocks on its planned date', () async {
      h.setTime(DateTime(2026, 4, 7));
      await h.runAutoUnlock();

      final day2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      expect(day2, isNotNull);
      expect(day2!.timePeriod.timeValue, DateTime(2026, 4, 7));
    });

    test('Day 2 unlocks even if Day 1 not completed', () async {
      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      expect(day1!.isCompleted, isFalse);

      h.setTime(DateTime(2026, 4, 7));
      await h.runAutoUnlock();

      final day2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      expect(day2, isNotNull);
    });

    test('Day 3 does NOT unlock before its planned date', () async {
      h.setTime(DateTime(2026, 4, 7));
      await h.runAutoUnlock();

      final day3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);
      expect(day3, isNull);
    });

    test('multiple days unlock in one pass when dates have passed', () async {
      h.setTime(DateTime(2026, 4, 8));
      await h.runAutoUnlock();

      final day2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      final day3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);
      expect(day2, isNotNull);
      expect(day3, isNotNull);
    });

    test('missed days get their planned dates, not current date', () async {
      h.setTime(DateTime(2026, 4, 8));
      await h.runAutoUnlock();

      final day2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      final day3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);

      expect(day2!.timePeriod.timeValue, DateTime(2026, 4, 7));
      expect(day3!.timePeriod.timeValue, DateTime(2026, 4, 8));
    });

    test('all days already created - auto-unlock is no-op', () async {
      h.setTime(DateTime(2026, 4, 8));
      await h.runAutoUnlock();

      final countBefore = await h.countAllGoals();

      await h.runAutoUnlock();

      final countAfter = await h.countAllGoals();
      expect(countAfter, countBefore);
    });

    test('Day 1 created at clone - not duplicated by auto-unlock', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.runAutoUnlock();

      expect(await h.countAllGoals(), 4);
    });

    test('auto-unlock runs twice on same day - idempotent', () async {
      h.setTime(DateTime(2026, 4, 7));
      await h.runAutoUnlock();
      final countAfterFirst = await h.countAllGoals();

      await h.runAutoUnlock();
      final countAfterSecond = await h.countAllGoals();

      expect(countAfterSecond, countAfterFirst);
    });
  });
}
