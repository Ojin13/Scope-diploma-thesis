import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_completion_dto.dart';
import 'package:scope/features/goals/domain/usecases/trigger_goal_completion_usecase.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late TriggerGoalCompletionUsecase usecase;
  late MockGoalRepository mockGoalRepository;
  late MockUserRepository mockUserRepository;
  late MockCompletionEventService mockCompletionEventService;
  late MockAnalyticsService mockAnalyticsService;
  late MockHandleGoalPostCompletionUseCase mockHandleGoalPostCompletionUseCase;
  late MockReconcileRetrospectionNotificationsUseCase mockReconcile;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockGoalRepository = MockGoalRepository();
    mockUserRepository = MockUserRepository();
    mockCompletionEventService = MockCompletionEventService();
    mockAnalyticsService = MockAnalyticsService();
    mockHandleGoalPostCompletionUseCase = MockHandleGoalPostCompletionUseCase();
    mockReconcile = MockReconcileRetrospectionNotificationsUseCase();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockHandleGoalPostCompletionUseCase(
        completedGoal: any(named: 'completedGoal'),
        parentGoal: any(named: 'parentGoal'),
      ),
    ).thenAnswer((_) async => null);
    when(
      () => mockUserRepository.grantExp(any()),
    ).thenAnswer((_) async => Success(AppUserBuilder().build()));
    when(
      () => mockUserRepository.grantGold(any()),
    ).thenAnswer((_) async => Success(AppUserBuilder().build()));
    when(() => mockReconcile()).thenAnswer((_) async {});

    usecase = TriggerGoalCompletionUsecase(
      mockGoalRepository,
      mockUserRepository,
      mockCompletionEventService,
      mockAnalyticsService,
      mockHandleGoalPostCompletionUseCase,
      mockReconcile,
    );

    when(
      () => mockCompletionEventService.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        reason: any(named: 'reason'),
      ),
    ).thenAnswer((_) async {});
  });

  group('TriggerGoalCompletionUsecase', () {
    group('completing a single goal', () {
      test('returns Success and updates goal', () async {
        final goal = GoalBuilder().withId('goal-1').build();
        final dto = GoalCompletionDto(
          goal: goal,
          isCompleted: true,
        );

        when(
          () => mockGoalRepository.update(any()),
        ).thenAnswer((_) async => Success(GoalBuilder().build()));

        final result = await usecase(dto);

        expect(result, isA<Success<void>>());
        verify(() => mockGoalRepository.update(any())).called(1);
      });

      test('queues grant reward event for premade goal', () async {
        final goal = GoalBuilder()
            .withId('goal-1')
            .withPremadeGoalId('pg_test')
            .build();
        final dto = GoalCompletionDto(
          goal: goal,
          isCompleted: true,
        );

        when(
          () => mockGoalRepository.update(any()),
        ).thenAnswer((_) async => Success(GoalBuilder().build()));

        await usecase(dto);

        verify(
          () => mockCompletionEventService.queueGrantRewardEvent(
            goldAmount: 25,
            expAmount: 25,
            reason: RewardReason.goalCompletion,
          ),
        ).called(1);
      });

      test(
        'grants EXP and gold scaled by time period for premade goal',
        () async {
          final goal = GoalBuilder()
              .withId('goal-1')
              .withPremadeGoalId('pg_test')
              .build();
          final dto = GoalCompletionDto(
            goal: goal,
            isCompleted: true,
          );

          when(
            () => mockGoalRepository.update(any()),
          ).thenAnswer((_) async => Success(GoalBuilder().build()));

          await usecase(dto);

          verify(() => mockUserRepository.grantExp(25)).called(1);
          verify(() => mockUserRepository.grantGold(25)).called(1);
        },
      );

      test('does not grant rewards when status unchanged', () async {
        final goal = GoalBuilder()
            .withId('goal-1')
            .withPremadeGoalId('pg_test')
            .completed()
            .build();
        final dto = GoalCompletionDto(
          goal: goal,
          isCompleted: true,
        );

        when(
          () => mockGoalRepository.update(any()),
        ).thenAnswer((_) async => Success(GoalBuilder().build()));

        await usecase(dto);

        verifyNever(() => mockUserRepository.grantExp(any()));
        verifyNever(() => mockUserRepository.grantGold(any()));
      });
    });

    group('container goals', () {
      test('grants rewards for premade container goals (e.g., day)', () async {
        final goal = GoalBuilder()
            .withId('container-1')
            .withPremadeGoalId('pg_test')
            .asContainer()
            .build();
        final dto = GoalCompletionDto(
          goal: goal,
          isCompleted: true,
        );

        when(
          () => mockGoalRepository.update(any()),
        ).thenAnswer((_) async => Success(GoalBuilder().build()));

        await usecase(dto);

        verify(() => mockUserRepository.grantExp(25)).called(1);
        verify(() => mockUserRepository.grantGold(25)).called(1);
      });
    });

    group('custom goals', () {
      test('does not grant rewards for custom goal completion', () async {
        final goal = GoalBuilder().withId('custom-1').build();
        final dto = GoalCompletionDto(
          goal: goal,
          isCompleted: true,
        );

        when(
          () => mockGoalRepository.update(any()),
        ).thenAnswer((_) async => Success(GoalBuilder().build()));

        await usecase(dto);

        verifyNever(() => mockUserRepository.grantExp(any()));
        verifyNever(() => mockUserRepository.grantGold(any()));
      });
    });

    group('uncompleting a goal', () {
      test(
        'revokes EXP and gold when uncompleting a premade goal',
        () async {
          final goal = GoalBuilder()
              .withId('goal-1')
              .withPremadeGoalId('pg_test')
              .completed()
              .build();
          final dto = GoalCompletionDto(
            goal: goal,
            isCompleted: false,
          );

          when(
            () => mockGoalRepository.update(any()),
          ).thenAnswer((_) async => Success(GoalBuilder().build()));

          await usecase(dto);

          verify(() => mockUserRepository.grantExp(-25)).called(1);
          verify(() => mockUserRepository.grantGold(-25)).called(1);
        },
      );
    });

    group('validation', () {
      test('returns Failure for inaccessible sub-goal', () async {
        final previousSibling = GoalBuilder().withId('sibling-1').build();
        final parentGoal = GoalBuilder().withId('parent-id').build();
        final goal = GoalBuilder()
            .withId('goal-2')
            .withParentGoal(parentGoal)
            .build();

        final hydratedParent = GoalBuilder().withId('parent-id').withSubGoals([
          previousSibling,
          goal,
        ]).build();

        when(
          () => mockGoalRepository.getHydratedById('parent-id'),
        ).thenAnswer((_) async => Success(hydratedParent));

        final dto = GoalCompletionDto(
          goal: goal,
          isCompleted: true,
        );

        final result = await usecase(dto);

        expect(result, isA<Failure<void>>());
        verifyNever(() => mockGoalRepository.update(any()));
      });
    });

    group('post-completion delegation', () {
      test(
        'delegates to HandleGoalPostCompletionUseCase when completing a sub-goal',
        () async {
          final parentGoal = GoalBuilder().withId('parent-id').build();
          final completingGoal = GoalBuilder()
              .withId('sub-id')
              .withParentGoal(parentGoal)
              .build();
          when(
            () => mockGoalRepository.update(any()),
          ).thenAnswer((_) async => Success(GoalBuilder().build()));
          when(
            () => mockGoalRepository.getHydratedById('parent-id'),
          ).thenAnswer(
            (_) async => Success(
              GoalBuilder()
                  .withId('parent-id')
                  .withAllowUnorderedCompletion(allow: true)
                  .build(),
            ),
          );

          await usecase(
            GoalCompletionDto(goal: completingGoal, isCompleted: true),
          );

          verify(
            () => mockHandleGoalPostCompletionUseCase(
              completedGoal: completingGoal,
              parentGoal: parentGoal,
            ),
          ).called(1);
        },
      );

      test(
        'recursively auto-completes parent when post-completion returns one',
        () async {
          final parentGoal = GoalBuilder().withId('parent-id').build();
          final completingGoal = GoalBuilder()
              .withId('sub-id')
              .withParentGoal(parentGoal)
              .build();
          final autoCompletingParent = GoalBuilder()
              .withId('parent-id')
              .build();
          when(
            () => mockGoalRepository.update(any()),
          ).thenAnswer((_) async => Success(GoalBuilder().build()));
          when(
            () => mockGoalRepository.getHydratedById('parent-id'),
          ).thenAnswer(
            (_) async => Success(
              GoalBuilder()
                  .withId('parent-id')
                  .withAllowUnorderedCompletion(allow: true)
                  .build(),
            ),
          );

          var callCount = 0;
          when(
            () => mockHandleGoalPostCompletionUseCase(
              completedGoal: any(named: 'completedGoal'),
              parentGoal: any(named: 'parentGoal'),
            ),
          ).thenAnswer((_) async {
            callCount++;
            return callCount == 1 ? autoCompletingParent : null;
          });

          await usecase(
            GoalCompletionDto(goal: completingGoal, isCompleted: true),
          );

          final captured = verify(
            () => mockGoalRepository.update(captureAny()),
          ).captured;
          expect(
            captured.any((g) => (g as Goal).id == 'parent-id' && g.isCompleted),
            isTrue,
          );
        },
      );

      test(
        'does not delegate when un-completing',
        () async {
          final parentGoal = GoalBuilder().withId('parent-id').build();
          final goal = GoalBuilder()
              .withId('sub-id')
              .withParentGoal(parentGoal)
              .build();
          when(
            () => mockGoalRepository.update(any()),
          ).thenAnswer((_) async => Success(GoalBuilder().build()));

          await usecase(GoalCompletionDto(goal: goal, isCompleted: false));

          verifyNever(
            () => mockHandleGoalPostCompletionUseCase(
              completedGoal: any(named: 'completedGoal'),
              parentGoal: any(named: 'parentGoal'),
            ),
          );
        },
      );

      test('does not delegate when completing a root goal', () async {
        final root = GoalBuilder().withId('root-id').build();
        when(
          () => mockGoalRepository.update(any()),
        ).thenAnswer((_) async => Success(GoalBuilder().build()));

        await usecase(GoalCompletionDto(goal: root, isCompleted: true));

        verifyNever(
          () => mockHandleGoalPostCompletionUseCase(
            completedGoal: any(named: 'completedGoal'),
            parentGoal: any(named: 'parentGoal'),
          ),
        );
      });
    });

    group('failure cases', () {
      test('returns Failure when goal update fails', () async {
        final goal = GoalBuilder().withId('goal-1').build();
        final dto = GoalCompletionDto(
          goal: goal,
          isCompleted: true,
        );

        when(
          () => mockGoalRepository.update(any()),
        ).thenAnswer((_) async => const Failure('update error'));

        final result = await usecase(dto);

        expect(result, isA<Failure<void>>());
      });

      test('returns Failure when unexpected exception occurs', () async {
        final goal = GoalBuilder().withId('goal-1').build();
        final dto = GoalCompletionDto(
          goal: goal,
          isCompleted: true,
        );

        when(
          () => mockGoalRepository.update(any()),
        ).thenThrow(Exception('Unexpected'));

        final result = await usecase(dto);

        expect(result, isA<Failure<void>>());
      });
    });

    group('completion notification sync', () {
      test(
        'reconciles retrospection notifications when completing a sub-goal',
        () async {
          final root = GoalBuilder().withId('root-id').build();
          final subGoal = GoalBuilder()
              .withId('sub-id')
              .withParentGoal(root)
              .build();
          when(
            () => mockGoalRepository.update(any()),
          ).thenAnswer((_) async => Success(GoalBuilder().build()));
          when(
            () => mockGoalRepository.getHydratedById(any()),
          ).thenAnswer(
            (_) async => Success(root.copyWith(allowUnorderedCompletion: true)),
          );

          await usecase(GoalCompletionDto(goal: subGoal, isCompleted: true));

          verify(() => mockReconcile()).called(1);
        },
      );

      test(
        'reconciles retrospection notifications when un-completing a sub-goal',
        () async {
          final root = GoalBuilder().withId('root-id').build();
          final subGoal = GoalBuilder()
              .withId('sub-id')
              .withParentGoal(root)
              .withIsCompleted(isCompleted: true)
              .build();
          when(
            () => mockGoalRepository.update(any()),
          ).thenAnswer((_) async => Success(GoalBuilder().build()));

          await usecase(GoalCompletionDto(goal: subGoal, isCompleted: false));

          verify(() => mockReconcile()).called(1);
        },
      );

      test(
        'reconciles retrospection notifications when completing a root goal',
        () async {
          final rootGoal = GoalBuilder().withId('root-id').build();
          when(
            () => mockGoalRepository.update(any()),
          ).thenAnswer((_) async => Success(GoalBuilder().build()));

          await usecase(
            GoalCompletionDto(goal: rootGoal, isCompleted: true),
          );

          verify(() => mockReconcile()).called(1);
        },
      );
    });
  });
}
