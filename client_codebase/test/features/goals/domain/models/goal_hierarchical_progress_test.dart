import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/goals/domain/models/goal.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  setUpAll(initTestEnvironment);

  group('GoalHierarchicalProgressX', () {
    group('task counts', () {
      test('returns 0 for goal with no tasks', () {
        final goal = GoalBuilder().withConnectedTasks([]).build();
        expect(goal.hierarchicalCompletedTaskCount, 0);
        expect(goal.hierarchicalTotalTaskCount, 0);
      });

      test('counts only own tasks when no sub-goals', () {
        final goal = GoalBuilder().withConnectedTasks([
          TaskBuilder().withId('t1').withIsCompleted(isCompleted: true).build(),
          TaskBuilder().withId('t2').build(),
          TaskBuilder().withId('t3').build(),
        ]).build();

        expect(goal.hierarchicalCompletedTaskCount, 1);
        expect(goal.hierarchicalTotalTaskCount, 3);
      });

      test('excludes deleted tasks', () {
        final goal = GoalBuilder().withConnectedTasks([
          TaskBuilder().withId('t1').withIsCompleted(isCompleted: true).build(),
          TaskBuilder().withId('t2').deleted().build(),
        ]).build();

        expect(goal.hierarchicalCompletedTaskCount, 1);
        expect(goal.hierarchicalTotalTaskCount, 1);
      });

      test('sums tasks across nested sub-goals', () {
        final weekGoal = GoalBuilder().withId('week').withConnectedTasks([
          TaskBuilder()
              .withId('wt1')
              .withIsCompleted(isCompleted: true)
              .build(),
          TaskBuilder()
              .withId('wt2')
              .withIsCompleted(isCompleted: true)
              .build(),
        ]).build();

        final monthGoal = GoalBuilder()
            .withId('month')
            .withConnectedTasks([
              TaskBuilder().withId('mt1').build(),
            ])
            .withSubGoals([weekGoal])
            .build();

        expect(monthGoal.hierarchicalCompletedTaskCount, 2);
        expect(monthGoal.hierarchicalTotalTaskCount, 3);
      });

      test('sums across 3 levels deep', () {
        final dayTask = TaskBuilder()
            .withId('dt1')
            .withIsCompleted(isCompleted: true)
            .build();

        final weekGoal = GoalBuilder().withId('week').withConnectedTasks([
          dayTask,
        ]).build();

        final monthGoal = GoalBuilder()
            .withId('month')
            .withConnectedTasks([
              TaskBuilder().withId('mt1').build(),
            ])
            .withSubGoals([weekGoal])
            .build();

        final yearGoal = GoalBuilder()
            .withId('year')
            .withConnectedTasks([
              TaskBuilder()
                  .withId('yt1')
                  .withIsCompleted(isCompleted: true)
                  .build(),
            ])
            .withSubGoals([monthGoal])
            .build();

        expect(yearGoal.hierarchicalCompletedTaskCount, 2);
        expect(yearGoal.hierarchicalTotalTaskCount, 3);
      });

      test('sums across multiple sibling sub-goals', () {
        final week1 = GoalBuilder().withId('week1').withConnectedTasks([
          TaskBuilder()
              .withId('w1t1')
              .withIsCompleted(isCompleted: true)
              .build(),
        ]).build();

        final week2 = GoalBuilder().withId('week2').withConnectedTasks([
          TaskBuilder().withId('w2t1').build(),
          TaskBuilder().withId('w2t2').build(),
        ]).build();

        final monthGoal = GoalBuilder().withId('month').withSubGoals([
          week1,
          week2,
        ]).build();

        expect(monthGoal.hierarchicalCompletedTaskCount, 1);
        expect(monthGoal.hierarchicalTotalTaskCount, 3);
      });
    });

    group('infocard counts', () {
      test('returns 0 for goal with no infocards', () {
        final goal = GoalBuilder().build();
        expect(goal.hierarchicalReadInfocardCount, 0);
        expect(goal.hierarchicalTotalInfocardCount, 0);
      });

      test('counts read and total infocards', () {
        final goal = GoalBuilder().withConnectedInfocards([
          InfocardBuilder().withId('ic1').read().build(),
          InfocardBuilder().withId('ic2').build(),
          InfocardBuilder().withId('ic3').read().build(),
        ]).build();

        expect(goal.hierarchicalReadInfocardCount, 2);
        expect(goal.hierarchicalTotalInfocardCount, 3);
      });

      test('excludes deleted infocards', () {
        final goal = GoalBuilder().withConnectedInfocards([
          InfocardBuilder().withId('ic1').read().build(),
          InfocardBuilder().withId('ic2').deleted().build(),
        ]).build();

        expect(goal.hierarchicalReadInfocardCount, 1);
        expect(goal.hierarchicalTotalInfocardCount, 1);
      });

      test('sums infocards across nested sub-goals', () {
        final weekGoal = GoalBuilder().withId('week').withConnectedInfocards([
          InfocardBuilder().withId('wic1').read().build(),
        ]).build();

        final monthGoal = GoalBuilder()
            .withId('month')
            .withConnectedInfocards([
              InfocardBuilder().withId('mic1').build(),
            ])
            .withSubGoals([weekGoal])
            .build();

        expect(monthGoal.hierarchicalReadInfocardCount, 1);
        expect(monthGoal.hierarchicalTotalInfocardCount, 2);
      });
    });

    group('combined item counts', () {
      test('combines tasks and infocards', () {
        final goal = GoalBuilder()
            .withConnectedTasks([
              TaskBuilder()
                  .withId('t1')
                  .withIsCompleted(isCompleted: true)
                  .build(),
              TaskBuilder().withId('t2').build(),
            ])
            .withConnectedInfocards([
              InfocardBuilder().withId('ic1').read().build(),
              InfocardBuilder().withId('ic2').build(),
            ])
            .build();

        expect(goal.hierarchicalCompletedItemCount, 2);
        expect(goal.hierarchicalTotalItemCount, 4);
      });

      test('progress fraction includes both tasks and infocards', () {
        final goal = GoalBuilder()
            .withConnectedTasks([
              TaskBuilder()
                  .withId('t1')
                  .withIsCompleted(isCompleted: true)
                  .build(),
              TaskBuilder().withId('t2').build(),
            ])
            .withConnectedInfocards([
              InfocardBuilder().withId('ic1').read().build(),
              InfocardBuilder().withId('ic2').build(),
            ])
            .build();

        expect(goal.hierarchicalProgressFraction, 0.5);
      });

      test('returns 0 fraction when no items exist', () {
        final goal = GoalBuilder().withConnectedTasks([]).build();
        expect(goal.hierarchicalProgressFraction, 0.0);
      });

      test('sums both tasks and infocards across hierarchy', () {
        final weekGoal = GoalBuilder()
            .withId('week')
            .withConnectedTasks([
              TaskBuilder()
                  .withId('wt1')
                  .withIsCompleted(isCompleted: true)
                  .build(),
            ])
            .withConnectedInfocards([
              InfocardBuilder().withId('wic1').read().build(),
            ])
            .build();

        final monthGoal = GoalBuilder()
            .withId('month')
            .withConnectedTasks([
              TaskBuilder().withId('mt1').build(),
            ])
            .withConnectedInfocards([
              InfocardBuilder().withId('mic1').build(),
            ])
            .withSubGoals([weekGoal])
            .build();

        expect(monthGoal.hierarchicalCompletedItemCount, 2);
        expect(monthGoal.hierarchicalTotalItemCount, 4);
        expect(monthGoal.hierarchicalProgressFraction, 0.5);
      });
    });

    group('allInfocardsRead', () {
      test('returns true when no infocards', () {
        final goal = GoalBuilder().build();
        expect(goal.allInfocardsRead, true);
      });

      test('returns true when all infocards are read', () {
        final goal = GoalBuilder().withConnectedInfocards([
          InfocardBuilder().withId('ic1').read().build(),
          InfocardBuilder().withId('ic2').read().build(),
        ]).build();

        expect(goal.allInfocardsRead, true);
      });

      test('returns false when some infocards are unread', () {
        final goal = GoalBuilder().withConnectedInfocards([
          InfocardBuilder().withId('ic1').read().build(),
          InfocardBuilder().withId('ic2').build(),
        ]).build();

        expect(goal.allInfocardsRead, false);
      });

      test('ignores deleted infocards', () {
        final goal = GoalBuilder().withConnectedInfocards([
          InfocardBuilder().withId('ic1').read().build(),
          InfocardBuilder().withId('ic2').deleted().build(),
        ]).build();

        expect(goal.allInfocardsRead, true);
      });
    });

    group('allInfocardsReadHierarchically', () {
      test('returns true when no infocards at any level', () {
        final subGoal = GoalBuilder().withId('sub').build();
        final goal = GoalBuilder().withSubGoals([subGoal]).build();
        expect(goal.allInfocardsReadHierarchically, true);
      });

      test('returns false when sub-goal has unread infocards', () {
        final subGoal = GoalBuilder().withId('sub').withConnectedInfocards([
          InfocardBuilder().withId('sic1').build(),
        ]).build();

        final goal = GoalBuilder()
            .withConnectedInfocards([
              InfocardBuilder().withId('ic1').read().build(),
            ])
            .withSubGoals([subGoal])
            .build();

        expect(goal.allInfocardsReadHierarchically, false);
      });

      test('returns true when all infocards read at all levels', () {
        final subGoal = GoalBuilder().withId('sub').withConnectedInfocards([
          InfocardBuilder().withId('sic1').read().build(),
        ]).build();

        final goal = GoalBuilder()
            .withConnectedInfocards([
              InfocardBuilder().withId('ic1').read().build(),
            ])
            .withSubGoals([subGoal])
            .build();

        expect(goal.allInfocardsReadHierarchically, true);
      });
    });
  });
}
