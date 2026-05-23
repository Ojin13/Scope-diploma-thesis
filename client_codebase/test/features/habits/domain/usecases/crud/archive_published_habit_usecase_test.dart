import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/usecases/crud/archive_published_habit_usecase.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/remote/dto/habits/archive_published_habit_response_dto.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late ArchivePublishedHabitUseCase usecase;
  late MockRemoteDbDataSource mockRemoteDbDataSource;
  late MockHabitRepository mockHabitRepository;
  late MockPremadeHabitRepository mockPremadeHabitRepository;
  late MockHabitIntervalRepository mockHabitIntervalRepository;
  late MockHabitUnitRepository mockHabitUnitRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockRemoteDbDataSource = MockRemoteDbDataSource();
    mockHabitRepository = MockHabitRepository();
    mockPremadeHabitRepository = MockPremadeHabitRepository();
    mockHabitIntervalRepository = MockHabitIntervalRepository();
    mockHabitUnitRepository = MockHabitUnitRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});

    final mockAuthRepository = MockAuthRepository();
    when(mockAuthRepository.isCurrentUserAnonymous).thenReturn(false);
    usecase = ArchivePublishedHabitUseCase(
      mockRemoteDbDataSource,
      mockHabitRepository,
      mockPremadeHabitRepository,
      mockHabitIntervalRepository,
      mockHabitUnitRepository,
      mockUnitOfWork,
      mockAnalyticsService,
      mockAuthRepository,
    );
  });

  group('ArchivePublishedHabitUseCase', () {
    const premadeHabitId = 'premade-1';

    group('API response handling', () {
      test('returns Failure when API call fails', () async {
        // Arrange
        when(
          () => mockRemoteDbDataSource.archivePublishedHabit(any()),
        ).thenAnswer((_) async => const Failure('network error'));

        // Act
        final result = await usecase(premadeHabitId);

        // Assert
        expect(result, isA<Failure<void>>());
      });

      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        when(
          () => mockRemoteDbDataSource.archivePublishedHabit(any()),
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(premadeHabitId);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('local habit unpublishing after API success', () {
      void stubApiSuccess() {
        when(
          () => mockRemoteDbDataSource.archivePublishedHabit(any()),
        ).thenAnswer(
          (_) async => const Success(ArchivePublishedHabitResponseDto()),
        );
      }

      void stubPremadeHabitNotFound() {
        when(
          () => mockPremadeHabitRepository.getById(any()),
        ).thenAnswer((_) async => const Failure('not found'));
      }

      test(
        'updates all local habits referencing the premade habit as unpublished',
        () async {
          // Arrange
          stubApiSuccess();

          final linkedHabit = HabitBuilder()
              .withId('habit-linked')
              .withPremadeHabitId(premadeHabitId)
              .build();
          final unrelatedHabit = HabitBuilder()
              .withId('habit-unrelated')
              .build();

          when(
            () => mockHabitRepository.getSnapshot(),
          ).thenAnswer((_) async => Success([linkedHabit, unrelatedHabit]));
          when(
            () => mockHabitRepository.updateWithNulls(any()),
          ).thenAnswer((_) async => Success(HabitBuilder().build()));
          stubPremadeHabitNotFound();

          // Act
          final result = await usecase(premadeHabitId);

          // Assert
          expect(result, isA<Success<void>>());
          final captured = verify(
            () => mockHabitRepository.updateWithNulls(captureAny()),
          ).captured;
          expect(captured, hasLength(1));
          final updatedHabit = captured.first as Habit;
          expect(updatedHabit.id, 'habit-linked');
          expect(updatedHabit.isPublished, false);
          expect(updatedHabit.premadeHabitId, null);
        },
      );

      test(
        'skips habit update when no habits reference the premade habit',
        () async {
          // Arrange
          stubApiSuccess();

          when(
            () => mockHabitRepository.getSnapshot(),
          ).thenAnswer((_) async => const Success(<Habit>[]));
          stubPremadeHabitNotFound();

          // Act
          final result = await usecase(premadeHabitId);

          // Assert
          expect(result, isA<Success<void>>());
          verifyNever(() => mockHabitRepository.updateWithNulls(any()));
        },
      );

      test(
        'still returns Success when habit snapshot fails (graceful)',
        () async {
          // Arrange
          stubApiSuccess();

          when(
            () => mockHabitRepository.getSnapshot(),
          ).thenAnswer((_) async => const Failure('snapshot error'));
          stubPremadeHabitNotFound();

          // Act
          final result = await usecase(premadeHabitId);

          // Assert
          expect(result, isA<Success<void>>());
        },
      );
    });

    group('local premade habit cleanup after API success', () {
      void stubApiSuccess() {
        when(
          () => mockRemoteDbDataSource.archivePublishedHabit(any()),
        ).thenAnswer(
          (_) async => const Success(ArchivePublishedHabitResponseDto()),
        );
        when(
          () => mockHabitRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<Habit>[]));
      }

      test(
        'deletes template intervals with isTemplate flag',
        () async {
          // Arrange
          stubApiSuccess();

          final linkedInterval = HabitIntervalBuilder()
              .withId('interval-linked')
              .asTemplate()
              .build();
          final regularInterval = HabitIntervalBuilder()
              .withId('interval-regular')
              .build(); // isTemplate is false

          final templateUnit = HabitUnitBuilder()
              .withId('unit-1')
              .global()
              .build();

          final premadeHabit = PremadeHabitBuilder()
              .withId(premadeHabitId)
              .withIntervals([linkedInterval, regularInterval])
              .withHabitUnit(templateUnit)
              .build();

          when(
            () => mockPremadeHabitRepository.getById(premadeHabitId),
          ).thenAnswer((_) async => Success(premadeHabit));
          when(
            () => mockHabitIntervalRepository.delete(any()),
          ).thenAnswer((_) async => const Success(1));
          when(
            () => mockPremadeHabitRepository.delete(any()),
          ).thenAnswer((_) async => const Success(1));

          // Act
          final result = await usecase(premadeHabitId);

          // Assert
          expect(result, isA<Success<void>>());
          verify(
            () => mockHabitIntervalRepository.delete('interval-linked'),
          ).called(1);
          verifyNever(
            () => mockHabitIntervalRepository.delete('interval-regular'),
          );
        },
      );

      test(
        'deletes template custom unit when isTemplate, not global, and custom type',
        () async {
          // Arrange
          stubApiSuccess();

          final templateCustomUnit = HabitUnitBuilder()
              .withId('unit-custom')
              .template()
              .withUnitType(UnitType.custom)
              .build();

          final premadeHabit = PremadeHabitBuilder()
              .withId(premadeHabitId)
              .withIntervals([])
              .withHabitUnit(templateCustomUnit)
              .build();

          when(
            () => mockPremadeHabitRepository.getById(premadeHabitId),
          ).thenAnswer((_) async => Success(premadeHabit));
          when(
            () => mockHabitUnitRepository.delete(any()),
          ).thenAnswer((_) async => const Success(1));
          when(
            () => mockPremadeHabitRepository.delete(any()),
          ).thenAnswer((_) async => const Success(1));

          // Act
          final result = await usecase(premadeHabitId);

          // Assert
          expect(result, isA<Success<void>>());
          verify(() => mockHabitUnitRepository.delete('unit-custom')).called(1);
        },
      );

      test('does not delete unit when it is global', () async {
        // Arrange
        stubApiSuccess();

        final globalUnit = HabitUnitBuilder()
            .withId('unit-global')
            .global()
            .template()
            .build();

        final premadeHabit = PremadeHabitBuilder()
            .withId(premadeHabitId)
            .withIntervals([])
            .withHabitUnit(globalUnit)
            .build();

        when(
          () => mockPremadeHabitRepository.getById(premadeHabitId),
        ).thenAnswer((_) async => Success(premadeHabit));
        when(
          () => mockPremadeHabitRepository.delete(any()),
        ).thenAnswer((_) async => const Success(1));

        // Act
        await usecase(premadeHabitId);

        // Assert
        verifyNever(() => mockHabitUnitRepository.delete(any()));
      });

      test('deletes the premade habit record itself', () async {
        // Arrange
        stubApiSuccess();

        final globalUnit = HabitUnitBuilder().withId('unit-1').global().build();

        final premadeHabit = PremadeHabitBuilder()
            .withId(premadeHabitId)
            .withIntervals([])
            .withHabitUnit(globalUnit)
            .build();

        when(
          () => mockPremadeHabitRepository.getById(premadeHabitId),
        ).thenAnswer((_) async => Success(premadeHabit));
        when(
          () => mockPremadeHabitRepository.delete(any()),
        ).thenAnswer((_) async => const Success(1));

        // Act
        await usecase(premadeHabitId);

        // Assert
        verify(
          () => mockPremadeHabitRepository.delete(premadeHabitId),
        ).called(1);
      });

      test(
        'still returns Success when premade habit not found locally',
        () async {
          // Arrange
          stubApiSuccess();

          when(
            () => mockPremadeHabitRepository.getById(premadeHabitId),
          ).thenAnswer((_) async => const Failure('not found'));

          // Act
          final result = await usecase(premadeHabitId);

          // Assert
          expect(result, isA<Success<void>>());
          verifyNever(() => mockHabitIntervalRepository.delete(any()));
          verifyNever(() => mockHabitUnitRepository.delete(any()));
          verifyNever(() => mockPremadeHabitRepository.delete(any()));
        },
      );
    });
  });
}
