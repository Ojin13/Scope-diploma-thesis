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
    await h.cloneTestGoal();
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

  // Advances time by one day so Day 2 unlocks.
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

  group('Month completion', () {
    test(
      'Phase 1 completes on time → Phase 2 created at planned date',
      () async {
        await completePhase1(at: DateTime(2026, 5, 6));

        final phase1 = await h.findGoalByPremadeId(F.phase1Id);
        expect(phase1!.isCompleted, isTrue);

        final phase2 = await h.findGoalByPremadeId(F.phase2Id);
        expect(phase2, isNotNull);
      },
    );

    test('Phase 1 completes early - Phase 2 NOT created', () async {
      h.setTime(DateTime(2026, 4, 13));
      await completeWeek1();
      await completeWeek2();

      final phase1 = await h.findGoalByPremadeId(F.phase1Id);
      expect(phase1!.isCompleted, isTrue);

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2, isNull);
    });

    test('Phase 1 completes late (July) → Phase 2 = July', () async {
      // completePhase1 bumps the day so completion lands on July 31.
      await completePhase1(at: DateTime(2026, 7, 30));

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2, isNotNull);
      expect(phase2!.timePeriod.timeValue, DateTime(2026, 7));
    });

    test('Phase 2 has no weeks - tasks created directly on month', () async {
      await completePhase1(at: DateTime(2026, 5, 6));

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2, isNotNull);

      final tasks = phase2!.connectedTasks.where((t) => !t.isDeleted).toList();
      expect(tasks, hasLength(F.phase2TaskCount));
      expect(phase2.subGoals, isEmpty);
      expect(phase2.connectedInfocards, hasLength(F.phase2InfocardCount));
    });

    test('Phase 2 completes → Phase 3 created', () async {
      await completePhase1(at: DateTime(2026, 5, 6));

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      h.setTime(DateTime(2026, 6, 10));
      await h.completeGoal(phase2!);

      final phase3 = await h.findGoalByPremadeId(F.phase3Id);
      expect(phase3, isNotNull);
      expect(
        phase3!.connectedTasks.where((t) => !t.isDeleted).toList(),
        hasLength(F.phase3TaskCount),
      );
    });

    test('Phase 2 completes late (Sep) → Phase 3 = September', () async {
      await completePhase1(at: DateTime(2026, 7, 31));

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      h.setTime(DateTime(2026, 9, 15));
      await h.completeGoal(phase2!);

      final phase3 = await h.findGoalByPremadeId(F.phase3Id);
      expect(phase3, isNotNull);
      expect(phase3!.timePeriod.timeValue, DateTime(2026, 9));
    });

    test('complete all 3 phases → Root auto-completes', () async {
      await completePhase1(at: DateTime(2026, 5, 6));

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      h.setTime(DateTime(2026, 6, 10));
      await h.completeGoal(phase2!);

      final phase3 = await h.findGoalByPremadeId(F.phase3Id);
      h.setTime(DateTime(2026, 7, 10));
      await h.completeGoal(phase3!);

      final root = await h.findGoalByPremadeId(F.rootId);
      expect(root!.isCompleted, isTrue);
    });
  });
}
