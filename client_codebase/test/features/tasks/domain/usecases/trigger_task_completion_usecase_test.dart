import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_completion_dto.dart';
import 'package:scope/features/tasks/domain/usecases/trigger_task_completion_usecase.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

class MockUserRepository extends Mock implements UserRepository {}

class MockUserEventQueuer extends Mock implements UserEventQueuer {}

void main() {
  late TriggerTaskCompletionUsecase usecase;
  late MockTaskRepository mockTaskRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;
  late MockUserRepository mockUserRepository;
  late MockUserEventQueuer mockUserEventQueuer;

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(RewardReason.taskCompletion);
  });

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();
    mockUserRepository = MockUserRepository();
    mockUserEventQueuer = MockUserEventQueuer();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockUserRepository.grantSilver(any()),
    ).thenAnswer((_) async => Success(AppUserBuilder().build()));
    when(
      () => mockUserEventQueuer.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        silverAmount: any(named: 'silverAmount'),
        reason: any(named: 'reason'),
      ),
    ).thenAnswer((_) async {});

    usecase = TriggerTaskCompletionUsecase(
      mockTaskRepository,
      mockUnitOfWork,
      mockAnalyticsService,
      mockUserRepository,
      mockUserEventQueuer,
    );
  });

  group('TriggerTaskCompletionUsecase', () {
    group('completing a single task (completeSubtasks=false)', () {
      test('returns Success, updates task, and grants silver', () async {
        final task = TaskBuilder()
            .withId('task-1')
            .withPriority(TaskPriorityType.normal)
            .withDifficulty(3)
            .build();
        final dto = TaskCompletionDto(
          originalTask: task,
          isCompleted: true,
          completeSubtasks: false,
        );

        when(
          () => mockTaskRepository.update(any()),
        ).thenAnswer((_) async => Success(task.copyWith(isCompleted: true)));

        final result = await usecase(dto);

        expect(result, isA<Success<void>>());
        final captured = verify(
          () => mockTaskRepository.update(captureAny()),
        ).captured;
        final updatedTask = captured.first as Task;
        expect(updatedTask.isCompleted, true);

        verify(() => mockUserRepository.grantSilver(1)).called(1);
        verify(
          () => mockUserEventQueuer.queueGrantRewardEvent(
            goldAmount: 0,
            expAmount: 0,
            silverAmount: 1,
            reason: RewardReason.taskCompletion,
          ),
        ).called(1);
      });
    });

    group('completing with subtasks (completeSubtasks=true)', () {
      test(
        'grants one silver per newly completed task in the cascade',
        () async {
          final subtask = TaskBuilder()
              .withId('sub-1')
              .withPriority(TaskPriorityType.low)
              .withDifficulty(1)
              .build();
          final task = TaskBuilder()
              .withId('task-1')
              .withPriority(TaskPriorityType.normal)
              .withDifficulty(3)
              .withSubTasks([subtask])
              .build();
          final dto = TaskCompletionDto(
            originalTask: task,
            isCompleted: true,
            completeSubtasks: true,
          );

          when(
            () => mockTaskRepository.completeAllSubTasks(any()),
          ).thenAnswer((_) async => const Success(3));

          final result = await usecase(dto);

          expect(result, isA<Success<void>>());
          verify(() => mockTaskRepository.completeAllSubTasks(any())).called(1);
          verify(() => mockUserRepository.grantSilver(3)).called(1);
          verify(
            () => mockUserEventQueuer.queueGrantRewardEvent(
              goldAmount: 0,
              expAmount: 0,
              silverAmount: 3,
              reason: RewardReason.taskCompletion,
            ),
          ).called(1);
        },
      );

      test(
        'skips silver grant when no tasks transitioned to completed',
        () async {
          final task = TaskBuilder().withId('task-1').completed().build();
          final dto = TaskCompletionDto(
            originalTask: task,
            isCompleted: true,
            completeSubtasks: true,
          );

          when(
            () => mockTaskRepository.completeAllSubTasks(any()),
          ).thenAnswer((_) async => const Success(0));

          final result = await usecase(dto);

          expect(result, isA<Success<void>>());
          verifyNever(() => mockUserRepository.grantSilver(any()));
          verifyNever(
            () => mockUserEventQueuer.queueGrantRewardEvent(
              goldAmount: any(named: 'goldAmount'),
              expAmount: any(named: 'expAmount'),
              silverAmount: any(named: 'silverAmount'),
              reason: any(named: 'reason'),
            ),
          );
        },
      );
    });

    group('uncompleting a task', () {
      test('returns Success and deducts silver', () async {
        final task = TaskBuilder()
            .withId('task-1')
            .completed()
            .withPriority(TaskPriorityType.normal)
            .withDifficulty(3)
            .build();
        final dto = TaskCompletionDto(
          originalTask: task,
          isCompleted: false,
          completeSubtasks: false,
        );

        when(
          () => mockTaskRepository.update(any()),
        ).thenAnswer((_) async => Success(task.copyWith(isCompleted: false)));

        final result = await usecase(dto);

        expect(result, isA<Success<void>>());
        verify(() => mockUserRepository.grantSilver(-1)).called(1);
        verify(
          () => mockUserEventQueuer.queueGrantRewardEvent(
            goldAmount: 0,
            expAmount: 0,
            silverAmount: -1,
            reason: RewardReason.taskCompletion,
          ),
        ).called(1);
      });
    });

    group('failure cases', () {
      test('returns Failure when task update fails', () async {
        final task = TaskBuilder().withId('task-1').build();
        final dto = TaskCompletionDto(
          originalTask: task,
          isCompleted: true,
          completeSubtasks: false,
        );

        when(
          () => mockTaskRepository.update(any()),
        ).thenAnswer((_) async => const Failure('update error'));

        final result = await usecase(dto);

        expect(result, isA<Failure<void>>());
      });

      test('returns Failure when unexpected exception occurs', () async {
        final task = TaskBuilder().withId('task-1').build();
        final dto = TaskCompletionDto(
          originalTask: task,
          isCompleted: true,
          completeSubtasks: false,
        );

        when(
          () => mockTaskRepository.update(any()),
        ).thenThrow(Exception('Unexpected'));

        final result = await usecase(dto);

        expect(result, isA<Failure<void>>());
      });
    });
  });
}
