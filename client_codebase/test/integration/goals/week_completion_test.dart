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

  Future<void> completeAllWeek1Days() async {
    await h.runAutoUnlock();

    final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
    await h.completeGoal(day1!);

    final day2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
    await h.completeGoal(day2!);

    final day3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);
    await h.completeGoal(day3!);
  }

  group('Week completion', () {
    test('Week 1 completes on time → Week 2 created at planned date', () async {
      h.setTime(DateTime(2026, 4, 13));
      await h.runAutoUnlock();
      await completeAllWeek1Days();

      final week2 = await h.findGoalByPremadeId(F.phase1Week2Id);
      expect(week2, isNotNull);
      final week2Day1 = await h.findGoalByPremadeId(F.phase1Week2Day1Id);
      expect(week2Day1, isNotNull);
    });

    test('Week 1 completes early - Week 2 NOT created', () async {
      h.setTime(DateTime(2026, 4, 8));
      await h.runAutoUnlock();
      await completeAllWeek1Days();

      final week2 = await h.findGoalByPremadeId(F.phase1Week2Id);
      expect(week2, isNull);
    });

    test(
      'Week 1 completes late → Week 2 created at max(planned, now)',
      () async {
        h.setTime(DateTime(2026, 4, 20));
        await h.runAutoUnlock();
        await completeAllWeek1Days();

        final week2 = await h.findGoalByPremadeId(F.phase1Week2Id);
        expect(week2, isNotNull);
        expect(week2!.started, DateTime(2026, 4, 20));
      },
    );

    test(
      'Week 1 completes very late (2+ weeks) → Week 2 starts from now',
      () async {
        h.setTime(DateTime(2026, 5, 4));
        await h.runAutoUnlock();
        await completeAllWeek1Days();

        final week2 = await h.findGoalByPremadeId(F.phase1Week2Id);
        expect(week2, isNotNull);
        expect(week2!.started, DateTime(2026, 5, 4));
      },
    );

    test("Week 2's Day 1 starts from week's actual start date", () async {
      h.setTime(DateTime(2026, 4, 16));
      await h.runAutoUnlock();
      await completeAllWeek1Days();

      final week2Day1 = await h.findGoalByPremadeId(F.phase1Week2Day1Id);
      expect(week2Day1, isNotNull);
      expect(week2Day1!.timePeriod.timeValue, DateTime(2026, 4, 16));
    });

    test('complete all 2 weeks → Phase 1 auto-completes', () async {
      h.setTime(DateTime(2026, 4, 13));
      await h.runAutoUnlock();
      await completeAllWeek1Days();

      h.setTime(DateTime(2026, 4, 14));
      await h.runAutoUnlock();

      final w2d1 = await h.findGoalByPremadeId(F.phase1Week2Day1Id);
      await h.completeGoal(w2d1!);

      final w2d2 = await h.findGoalByPremadeId(F.phase1Week2Day2Id);
      await h.completeGoal(w2d2!);

      final week2 = await h.findGoalByPremadeId(F.phase1Week2Id);
      expect(week2!.isCompleted, isTrue);

      final phase1 = await h.findGoalByPremadeId(F.phase1Id);
      expect(phase1!.isCompleted, isTrue);
    });

    test('complete 1 of 2 weeks - Phase does NOT auto-complete', () async {
      h.setTime(DateTime(2026, 4, 13));
      await h.runAutoUnlock();
      await completeAllWeek1Days();

      final phase1 = await h.findGoalByPremadeId(F.phase1Id);
      expect(phase1!.isCompleted, isFalse);
    });

    test('Week 2 with 2 days - completes after both days done', () async {
      h.setTime(DateTime(2026, 4, 13));
      await h.runAutoUnlock();
      await completeAllWeek1Days();

      h.setTime(DateTime(2026, 4, 14));
      await h.runAutoUnlock();

      final w2d1 = await h.findGoalByPremadeId(F.phase1Week2Day1Id);
      await h.completeGoal(w2d1!);

      final week2Before = await h.findGoalByPremadeId(F.phase1Week2Id);
      expect(week2Before!.isCompleted, isFalse);

      final w2d2 = await h.findGoalByPremadeId(F.phase1Week2Day2Id);
      await h.completeGoal(w2d2!);

      final week2After = await h.findGoalByPremadeId(F.phase1Week2Id);
      expect(week2After!.isCompleted, isTrue);
    });
  });
}
