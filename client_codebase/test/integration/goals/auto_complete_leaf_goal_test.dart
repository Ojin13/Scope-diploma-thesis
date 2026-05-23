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
  });

  tearDown(() async => h.tearDown());

  group('Auto-complete leaf goal', () {
    // The bloc triggers goal completion. These tests cover the manual
    // completion path through the cascade.
    test('completing Day 1 goal triggers cascade correctly', () async {
      h.setTime(DateTime(2026, 4, 8));
      await h.runAutoUnlock();

      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      expect(day1!.connectedTasks.where((t) => !t.isDeleted), hasLength(1));

      final result = await h.completeGoal(day1);
      expect(result, isA<Success<void>>());

      final day1After = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      expect(day1After!.isCompleted, isTrue);
    });

    test('Phase 1 infocard exists and is attached correctly', () async {
      final phase1 = await h.findGoalByPremadeId(F.phase1Id);
      expect(phase1!.connectedInfocards, hasLength(F.phase1InfocardCount));
      expect(phase1.connectedInfocards.first.name, 'Phase 1 infocard');
    });

    test('root infocard does not block day completion', () async {
      h.setTime(DateTime(2026, 4, 8));
      await h.runAutoUnlock();

      final root = await h.findGoalByPremadeId(F.rootId);
      expect(root!.connectedInfocards, isNotEmpty);

      // Infocards live on the root, not on the day, so the day still completes.
      final day1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
      final result = await h.completeGoal(day1!);
      expect(result, isA<Success<void>>());
    });
  });
}
