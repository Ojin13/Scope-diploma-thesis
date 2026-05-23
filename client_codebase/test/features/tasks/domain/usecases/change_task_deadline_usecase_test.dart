import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/tasks/domain/usecases/change_task_deadline_usecase.dart';
import 'package:scope/features/tasks/domain/usecases/dto/change_task_deadline_dto.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late ChangeTaskDeadlineUsecase usecase;
  late MockTaskRepository mockTaskRepository;
  late MockTimePeriodRepository mockTimePeriodRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    mockTimePeriodRepository = MockTimePeriodRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});

    usecase = ChangeTaskDeadlineUsecase(
      mockTaskRepository,
      mockTimePeriodRepository,
      mockUnitOfWork,
    );
  });

  group('ChangeTaskDeadlineUsecase', () {
    final task = TaskBuilder()
        .withId('task-1')
        .withTimePeriod(
          TimePeriodBuilder()
              .withType(TimePeriodType.day)
              .withTimeValue(DateTime(2025, 6, 15))
              .build(),
        )
        .build();

    group('when all dependencies succeed', () {
      test('returns Success', () async {
        // Arrange
        final newTimePeriod = TimePeriodBuilder()
            .withType(TimePeriodType.day)
            .withTimeValue(DateTime(2025, 6, 20))
            .build();

        final dto = ChangeTaskDeadlineDto(
          task: task,
          newTimePeriodValue: DateTime(2025, 6, 20),
        );

        when(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).thenAnswer((_) async => Success(newTimePeriod));

        when(
          () => mockTaskRepository.updateTimePeriodWithSubtasks(any(), any()),
        ).thenAnswer((_) async => const Success(null));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: TimePeriodType.day,
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).called(1);
        verify(
          () => mockTaskRepository.updateTimePeriodWithSubtasks(any(), any()),
        ).called(1);
      });
    });

    group('when time period initialization fails', () {
      test('returns Failure', () async {
        // Arrange
        final dto = ChangeTaskDeadlineDto(
          task: task,
          newTimePeriodValue: DateTime(2025, 6, 20),
        );

        when(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).thenAnswer((_) async => const Failure('time period error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(
          () => mockTaskRepository.updateTimePeriodWithSubtasks(any(), any()),
        );
      });
    });

    group('when updateTimePeriodWithSubtasks fails', () {
      test('returns Failure', () async {
        // Arrange
        final newTimePeriod = TimePeriodBuilder().build();
        final dto = ChangeTaskDeadlineDto(
          task: task,
          newTimePeriodValue: DateTime(2025, 6, 20),
        );

        when(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).thenAnswer((_) async => Success(newTimePeriod));

        when(
          () => mockTaskRepository.updateTimePeriodWithSubtasks(any(), any()),
        ).thenAnswer((_) async => const Failure('update error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        final dto = ChangeTaskDeadlineDto(
          task: task,
          newTimePeriodValue: DateTime(2025, 6, 20),
        );

        when(
          () => mockTimePeriodRepository.handleTimePeriodInitialization(
            timePeriodType: any(named: 'timePeriodType'),
            timePeriodValue: any(named: 'timePeriodValue'),
          ),
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
