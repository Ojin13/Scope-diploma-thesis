import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/models/goal_guided_journal_status.dart';
import 'package:scope/features/goals/domain/usecases/auto_complete_leaf_goal_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late CheckLeafGoalAutoCompletionUsecase usecase;
  late MockGoalRepository mockGoalRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockGoalRepository = MockGoalRepository();
    usecase = CheckLeafGoalAutoCompletionUsecase(mockGoalRepository);
  });

  const goalId = 'goal-1';

  group('CheckLeafGoalAutoCompletionUsecase', () {
    test('returns goal when all tasks done and all infocards read', () async {
      final goal = GoalBuilder()
          .withId(goalId)
          .withPremadeGoalId('pg_test')
          .withConnectedTasks([
            TaskBuilder()
                .withId('t1')
                .withIsCompleted(isCompleted: true)
                .build(),
          ])
          .withConnectedInfocards([
            InfocardBuilder().withId('ic1').read().build(),
          ])
          .build();

      when(
        () => mockGoalRepository.getHydratedById(goalId),
      ).thenAnswer((_) async => Success(goal));

      final result = await usecase(goalId);

      expect(result, isA<Success<dynamic>>());
      expect(result.getValue(), equals(goal));
    });

    test('returns goal with no tasks and all infocards read', () async {
      final goal = GoalBuilder()
          .withId(goalId)
          .withPremadeGoalId('pg_test')
          .withConnectedInfocards([
            InfocardBuilder().withId('ic1').read().build(),
          ])
          .build();

      when(
        () => mockGoalRepository.getHydratedById(goalId),
      ).thenAnswer((_) async => Success(goal));

      final result = await usecase(goalId);

      expect(result, isA<Success<dynamic>>());
      expect(result.getValue(), equals(goal));
    });

    test('returns goal with all tasks done and no infocards', () async {
      final goal = GoalBuilder()
          .withId(goalId)
          .withPremadeGoalId('pg_test')
          .withConnectedTasks([
            TaskBuilder()
                .withId('t1')
                .withIsCompleted(isCompleted: true)
                .build(),
          ])
          .build();

      when(
        () => mockGoalRepository.getHydratedById(goalId),
      ).thenAnswer((_) async => Success(goal));

      final result = await usecase(goalId);

      expect(result, isA<Success<dynamic>>());
      expect(result.getValue(), equals(goal));
    });

    test('returns null for non-premade goals', () async {
      final goal = GoalBuilder().withId(goalId).withConnectedTasks([
        TaskBuilder().withId('t1').withIsCompleted(isCompleted: true).build(),
      ]).build();

      when(
        () => mockGoalRepository.getHydratedById(goalId),
      ).thenAnswer((_) async => Success(goal));

      final result = await usecase(goalId);

      expect(result, isA<Success<dynamic>>());
      expect(result.getValue(), isNull);
    });

    test('returns null for goals with sub-goals', () async {
      final goal = GoalBuilder()
          .withId(goalId)
          .withPremadeGoalId('pg_test')
          .withSubGoals([GoalBuilder().withId('sub-1').build()])
          .build();

      when(
        () => mockGoalRepository.getHydratedById(goalId),
      ).thenAnswer((_) async => Success(goal));

      final result = await usecase(goalId);

      expect(result, isA<Success<dynamic>>());
      expect(result.getValue(), isNull);
    });

    test('returns null for already completed goals', () async {
      final goal = GoalBuilder()
          .withId(goalId)
          .withPremadeGoalId('pg_test')
          .withIsCompleted(isCompleted: true)
          .build();

      when(
        () => mockGoalRepository.getHydratedById(goalId),
      ).thenAnswer((_) async => Success(goal));

      final result = await usecase(goalId);

      expect(result, isA<Success<dynamic>>());
      expect(result.getValue(), isNull);
    });

    test('returns null when tasks are incomplete', () async {
      final goal = GoalBuilder()
          .withId(goalId)
          .withPremadeGoalId('pg_test')
          .withConnectedTasks([
            TaskBuilder().withId('t1').build(),
          ])
          .withConnectedInfocards([
            InfocardBuilder().withId('ic1').read().build(),
          ])
          .build();

      when(
        () => mockGoalRepository.getHydratedById(goalId),
      ).thenAnswer((_) async => Success(goal));

      final result = await usecase(goalId);

      expect(result, isA<Success<dynamic>>());
      expect(result.getValue(), isNull);
    });

    test('returns null when infocards are unread', () async {
      final goal = GoalBuilder()
          .withId(goalId)
          .withPremadeGoalId('pg_test')
          .withConnectedTasks([
            TaskBuilder()
                .withId('t1')
                .withIsCompleted(isCompleted: true)
                .build(),
          ])
          .withConnectedInfocards([
            InfocardBuilder().withId('ic1').build(),
          ])
          .build();

      when(
        () => mockGoalRepository.getHydratedById(goalId),
      ).thenAnswer((_) async => Success(goal));

      final result = await usecase(goalId);

      expect(result, isA<Success<dynamic>>());
      expect(result.getValue(), isNull);
    });

    test(
      'returns goal even when required guided journals are incomplete '
      '(journals are optional reflections, not blockers)',
      () async {
        final goal = GoalBuilder()
            .withId(goalId)
            .withPremadeGoalId('pg_test')
            .withConnectedGuidedJournals([
              const GoalGuidedJournalStatus(
                guidedJournalQuestionSetId: 'qs-1',
                questionSetName: 'Reflection',
                isRequired: true,
                isCompleted: false,
              ),
            ])
            .build();

        when(
          () => mockGoalRepository.getHydratedById(goalId),
        ).thenAnswer((_) async => Success(goal));

        final result = await usecase(goalId);

        expect(result, isA<Success<dynamic>>());
        expect(result.getValue(), equals(goal));
      },
    );

    test(
      'returns goal when all required guided journals are completed',
      () async {
        final goal = GoalBuilder()
            .withId(goalId)
            .withPremadeGoalId('pg_test')
            .withConnectedGuidedJournals([
              const GoalGuidedJournalStatus(
                guidedJournalQuestionSetId: 'qs-1',
                questionSetName: 'Reflection',
                isRequired: true,
                isCompleted: true,
              ),
              const GoalGuidedJournalStatus(
                guidedJournalQuestionSetId: 'qs-2',
                questionSetName: 'Optional Check-in',
                isRequired: false,
                isCompleted: false,
              ),
            ])
            .build();

        when(
          () => mockGoalRepository.getHydratedById(goalId),
        ).thenAnswer((_) async => Success(goal));

        final result = await usecase(goalId);

        expect(result, isA<Success<dynamic>>());
        expect(result.getValue(), equals(goal));
      },
    );

    test('returns Failure when hydration fails', () async {
      when(
        () => mockGoalRepository.getHydratedById(goalId),
      ).thenAnswer((_) async => const Failure('DB error'));

      final result = await usecase(goalId);

      expect(result, isA<Failure<dynamic>>());
    });
  });
}
