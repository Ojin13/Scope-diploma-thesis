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
  });

  tearDown(() async => h.tearDown());

  Future<void> completeWeek1() async {
    await h.runAutoUnlock();
    final d1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
    await h.completeGoal(d1!);
    final d2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
    await h.completeGoal(d2!);
    final d3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);
    await h.completeGoal(d3!);
  }

  // Bumps time by one day so Day 2 unlocks.
  Future<void> completeWeek2() async {
    final currentTime = MockableDate.localNow();
    h.setTime(currentTime.add(const Duration(days: 1)));
    await h.runAutoUnlock();
    final w2d1 = await h.findGoalByPremadeId(F.phase1Week2Day1Id);
    await h.completeGoal(w2d1!);
    final w2d2 = await h.findGoalByPremadeId(F.phase1Week2Day2Id);
    await h.completeGoal(w2d2!);
  }

  Future<void> completePhase1({required DateTime at}) async {
    h.setTime(at);
    await completeWeek1();
    await completeWeek2();
  }

  group('Time period correctness', () {
    test('clone on Monday → Day 1 = Monday', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      expect(day1!.timePeriod.timeValue, DateTime(2026, 4, 6));
    });

    test('clone on Friday → Day 1 = Friday, Week = Monday before', () async {
      h.setTime(DateTime(2026, 4, 10));
      await h.cloneTestGoal();

      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      expect(day1!.timePeriod.timeValue, DateTime(2026, 4, 10));

      final week1 = await h.findGoalByPremadeId(F.phase1Week1Id);
      expect(week1!.timePeriod.timeValue, DateTime(2026, 4, 6));
    });

    test('late week unlock on Thursday → Day 1 = Thursday', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      h.setTime(DateTime(2026, 4, 16));
      await completeWeek1();

      final w2d1 = await h.findGoalByPremadeId(F.phase1Week2Day1Id);
      expect(w2d1, isNotNull);
      expect(w2d1!.timePeriod.timeValue, DateTime(2026, 4, 16));
    });

    test('late month unlock (July 31) → Phase = July (not August)', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      // completePhase1 bumps a day so completion lands on July 31.
      await completePhase1(at: DateTime(2026, 7, 30));

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2, isNotNull);
      expect(phase2!.timePeriod.timeValue, DateTime(2026, 7));
    });

    test('late month unlock (July 1) → Phase = July', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      await completePhase1(at: DateTime(2026, 7));

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2, isNotNull);
      expect(phase2!.timePeriod.timeValue, DateTime(2026, 7));
    });

    test('plannedStart exactly equals now → created at planned', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      h.setTime(DateTime(2026, 4, 7));
      await h.runAutoUnlock();

      final day2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      expect(day2, isNotNull);
      expect(day2!.timePeriod.timeValue, DateTime(2026, 4, 7));
    });

    test('day-level always uses plannedStart even if past', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      h.setTime(DateTime(2026, 4, 10));
      await h.runAutoUnlock();

      final day2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
      expect(day2!.timePeriod.timeValue, DateTime(2026, 4, 7));

      final day3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);
      expect(day3!.timePeriod.timeValue, DateTime(2026, 4, 8));
    });

    test('Phase 1 done July, Phase 2 done Aug → Phase 3 = August', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      await completePhase1(at: DateTime(2026, 7, 15));

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2, isNotNull);

      h.setTime(DateTime(2026, 8, 20));
      await h.completeGoal(phase2!);

      final phase3 = await h.findGoalByPremadeId(F.phase3Id);
      expect(phase3, isNotNull);
      expect(phase3!.timePeriod.timeValue, DateTime(2026, 8));
    });

    test('Phase 1 done July 31 → Phase 2 = July', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      await completePhase1(at: DateTime(2026, 7, 30));

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2!.timePeriod.timeValue, DateTime(2026, 7));
    });

    test('no offset double-counting on Phase 2', () async {
      h.setTime(DateTime(2026, 4, 6));
      await h.cloneTestGoal();

      await completePhase1(at: DateTime(2026, 5, 6));

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2, isNotNull);
      expect(phase2!.timePeriod.timeValue, DateTime(2026, 5));
    });
  });
}
