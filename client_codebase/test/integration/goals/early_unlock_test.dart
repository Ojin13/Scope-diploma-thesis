import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/usecases/dto/unlock_sub_goal_early_dto.dart';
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

  Future<void> completeWeek1() async {
    await h.runAutoUnlock();
    final d1 = await h.findGoalByPremadeId(F.phase1Week1Day1Id);
    await h.completeGoal(d1!);
    final d2 = await h.findGoalByPremadeId(F.phase1Week1Day2Id);
    await h.completeGoal(d2!);
    final d3 = await h.findGoalByPremadeId(F.phase1Week1Day3Id);
    await h.completeGoal(d3!);
  }

  Future<PremadeGoal> getPremadeGoal(String premadeGoalId) async {
    final premadeGoals = await h.getAllPremadeGoals();
    PremadeGoal? find(List<PremadeGoal> goals) {
      for (final pg in goals) {
        if (pg.id == premadeGoalId) return pg;
        final found = find(pg.subGoals);
        if (found != null) return found;
      }
      return null;
    }

    return find(premadeGoals)!;
  }

  group('Early unlock', () {
    test('early unlock Week 2 creates it at PLANNED time period', () async {
      h.setTime(DateTime(2026, 4, 9));
      await completeWeek1();

      expect(await h.findGoalByPremadeId(F.phase1Week2Id), isNull);

      final parentGoal = await h.findGoalByPremadeId(F.phase1Id);
      final premadeWeek2 = await getPremadeGoal(F.phase1Week2Id);

      final result = await h.unlockSubGoalEarlyUseCase(
        UnlockSubGoalEarlyDto(
          parentGoal: parentGoal!,
          premadeSubGoal: premadeWeek2,
          goldCost: 10,
          plannedStart: DateTime(2026, 4, 13),
        ),
      );
      expect(result, isA<Success<void>>());

      final week2 = await h.findGoalByPremadeId(F.phase1Week2Id);
      expect(week2, isNotNull);
      expect(week2!.started, DateTime(2026, 4, 13));
    });

    test('early unlock with 0 gold cost works', () async {
      h.setTime(DateTime(2026, 4, 12));
      await completeWeek1();

      final parentGoal = await h.findGoalByPremadeId(F.phase1Id);
      final premadeWeek2 = await getPremadeGoal(F.phase1Week2Id);

      final result = await h.unlockSubGoalEarlyUseCase(
        UnlockSubGoalEarlyDto(
          parentGoal: parentGoal!,
          premadeSubGoal: premadeWeek2,
          goldCost: 0,
          plannedStart: DateTime(2026, 4, 13),
        ),
      );
      expect(result, isA<Success<void>>());

      final week2 = await h.findGoalByPremadeId(F.phase1Week2Id);
      expect(week2, isNotNull);
    });

    test('early unlock cascades - creates Day 1 of Week 2', () async {
      h.setTime(DateTime(2026, 4, 9));
      await completeWeek1();

      final parentGoal = await h.findGoalByPremadeId(F.phase1Id);
      final premadeWeek2 = await getPremadeGoal(F.phase1Week2Id);

      await h.unlockSubGoalEarlyUseCase(
        UnlockSubGoalEarlyDto(
          parentGoal: parentGoal!,
          premadeSubGoal: premadeWeek2,
          goldCost: 10,
          plannedStart: DateTime(2026, 4, 13),
        ),
      );

      final week2 = await h.findGoalByPremadeId(F.phase1Week2Id);
      expect(week2, isNotNull);

      final w2d1 = await h.findGoalByPremadeId(F.phase1Week2Day1Id);
      expect(w2d1, isNotNull);
    });

    test('early unlock Phase 2 - tasks + infocards created', () async {
      h.setTime(DateTime(2026, 4, 13));
      await completeWeek1();

      h.setTime(DateTime(2026, 4, 14));
      await h.runAutoUnlock();
      final w2d1 = await h.findGoalByPremadeId(F.phase1Week2Day1Id);
      await h.completeGoal(w2d1!);
      final w2d2 = await h.findGoalByPremadeId(F.phase1Week2Day2Id);
      await h.completeGoal(w2d2!);

      expect(await h.findGoalByPremadeId(F.phase2Id), isNull);

      final parentGoal = await h.findGoalByPremadeId(F.rootId);
      final premadePhase2 = await getPremadeGoal(F.phase2Id);

      await h.unlockSubGoalEarlyUseCase(
        UnlockSubGoalEarlyDto(
          parentGoal: parentGoal!,
          premadeSubGoal: premadePhase2,
          goldCost: 50,
          plannedStart: DateTime(2026, 5),
        ),
      );

      final phase2 = await h.findGoalByPremadeId(F.phase2Id);
      expect(phase2, isNotNull);

      final tasks = phase2!.connectedTasks.where((t) => !t.isDeleted).toList();
      expect(tasks, hasLength(F.phase2TaskCount));
      expect(phase2.connectedInfocards, hasLength(F.phase2InfocardCount));
    });
  });
}
