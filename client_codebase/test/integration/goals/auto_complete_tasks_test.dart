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

  Future<void> createPhase2() async {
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
  }

  group('Auto-complete via task completion', () {
    test('complete all Phase 2 tasks → Phase 2 auto-completes', () async {
      await createPhase2();

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2, isNotNull);
      expect(phase2!.isCompleted, isFalse);

      await h.readAllInfocards(phase2);

      final tasks = phase2.connectedTasks.where((t) => !t.isDeleted).toList();
      expect(tasks, hasLength(F.phase2TaskCount));

      for (final task in tasks) {
        await h.completeTaskAndCheckAutoComplete(
          task,
          goalId: phase2.id,
        );
      }

      final phase2After = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2After!.isCompleted, isTrue);
    });

    test('Phase 2 auto-complete cascades → Phase 3 created', () async {
      await createPhase2();

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);

      await h.readAllInfocards(phase2!);

      final tasks = phase2.connectedTasks.where((t) => !t.isDeleted).toList();

      h.setTime(DateTime(2026, 6, 10));

      for (final task in tasks) {
        await h.completeTaskAndCheckAutoComplete(
          task,
          goalId: phase2.id,
        );
      }

      final phase3 = await h.findGoalByPremadeId(F.phase3Id);
      expect(phase3, isNotNull);
      expect(
        phase3!.connectedTasks.where((t) => !t.isDeleted).toList(),
        hasLength(F.phase3TaskCount),
      );
    });

    test('complete partial tasks → Phase 2 NOT auto-completed', () async {
      await createPhase2();

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      final tasks = phase2!.connectedTasks.where((t) => !t.isDeleted).toList();

      await h.completeTaskAndCheckAutoComplete(
        tasks.first,
        goalId: phase2.id,
      );

      final phase2After = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2After!.isCompleted, isFalse);

      final phase3 = await h.findGoalByPremadeId(F.phase3Id);
      expect(phase3, isNull);
    });
  });
}
