import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/usecases/get_real_life_stats_usecase.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GetRealLifeStatsUseCase usecase;
  late MockAuthRepository mockAuthRepository;
  late MockUserRepository mockUserRepository;
  late MockHabitRepository mockHabitRepository;
  late MockJournalEntryRepository mockJournalEntryRepository;
  late MockDayChangeService mockDayChangeService;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockUserRepository = MockUserRepository();
    mockHabitRepository = MockHabitRepository();
    mockJournalEntryRepository = MockJournalEntryRepository();
    mockDayChangeService = MockDayChangeService();
    usecase = GetRealLifeStatsUseCase(
      mockAuthRepository,
      mockUserRepository,
      mockHabitRepository,
      mockJournalEntryRepository,
      mockDayChangeService,
    );
  });

  tearDown(MockableDate.resetTestNow);

  group('GetRealLifeStatsUseCase', () {
    group('when all dependencies succeed', () {
      test('returns Success with a stream', () async {
        // Arrange
        when(
          () => mockAuthRepository.authStateChanges,
        ).thenAnswer((_) => Stream.value('test-user-id'));
        when(() => mockUserRepository.getStream()).thenReturn(
          Success(Stream.value(<AppUser>[AppUserBuilder().build()])),
        );
        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(Success(Stream.value(<Habit>[])));
        when(
          () => mockJournalEntryRepository.getHydratedStream(),
        ).thenReturn(Success(Stream.value(<JournalEntry>[])));
        when(
          () => mockDayChangeService.dayChangeStream,
        ).thenAnswer((_) => Stream.value(DateTime(2025, 6, 15)));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Success<Stream<RealLifeStats>>>());
      });
    });

    group('when habits stream fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockAuthRepository.authStateChanges,
        ).thenAnswer((_) => Stream.value('test-user-id'));
        when(
          () => mockUserRepository.getStream(),
        ).thenReturn(Success(Stream.value(<AppUser>[])));
        when(
          () => mockHabitRepository.getHydratedStream(),
        ).thenReturn(const Failure('habits stream error'));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Failure<Stream<RealLifeStats>>>());
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        when(
          () => mockAuthRepository.authStateChanges,
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Failure<Stream<RealLifeStats>>>());
      });
    });

    group('stream content', () {
      test(
        'emits RealLifeStats with empty values when user is not found',
        () async {
          // Arrange
          MockableDate.setTestNow(DateTime(2025, 6, 15));

          when(
            () => mockAuthRepository.authStateChanges,
          ).thenAnswer((_) => Stream.value('non-existent-user-id'));
          when(() => mockUserRepository.getStream()).thenReturn(
            Success(
              Stream.value(<AppUser>[
                AppUserBuilder().withId('different-user-id').build(),
              ]),
            ),
          );
          when(
            () => mockHabitRepository.getHydratedStream(),
          ).thenReturn(Success(Stream.value(<Habit>[])));
          when(
            () => mockJournalEntryRepository.getHydratedStream(),
          ).thenReturn(Success(Stream.value(<JournalEntry>[])));
          when(
            () => mockDayChangeService.dayChangeStream,
          ).thenAnswer((_) => Stream.value(DateTime(2025, 6, 15)));

          // Act
          final result = await usecase(NoParams());
          final stream = (result as Success<Stream<RealLifeStats>>).value;
          final stats = await stream.first;

          // Assert
          expect(stats.strength, equals(50));
          expect(stats.intelligence, equals(50));
          expect(stats.social, equals(50));
          expect(stats.vitality, equals(50));
          expect(stats.clarity, equals(50));
        },
      );

      test(
        'emits RealLifeStats with empty values when auth state is null',
        () async {
          // Arrange
          MockableDate.setTestNow(DateTime(2025, 6, 15));

          when(
            () => mockAuthRepository.authStateChanges,
          ).thenAnswer((_) => Stream.value(null));
          when(() => mockUserRepository.getStream()).thenReturn(
            Success(Stream.value(<AppUser>[AppUserBuilder().build()])),
          );
          when(
            () => mockHabitRepository.getHydratedStream(),
          ).thenReturn(Success(Stream.value(<Habit>[])));
          when(
            () => mockJournalEntryRepository.getHydratedStream(),
          ).thenReturn(Success(Stream.value(<JournalEntry>[])));
          when(
            () => mockDayChangeService.dayChangeStream,
          ).thenAnswer((_) => Stream.value(DateTime(2025, 6, 15)));

          // Act
          final result = await usecase(NoParams());
          final stream = (result as Success<Stream<RealLifeStats>>).value;
          final stats = await stream.first;

          // Assert
          expect(stats.strength, equals(50));
          expect(stats.intelligence, equals(50));
          expect(stats.social, equals(50));
          expect(stats.vitality, equals(50));
          expect(stats.clarity, equals(50));
        },
      );

      test(
        'emits RealLifeStats with initial values when user has no habits',
        () async {
          // Arrange
          final today = DateTime(2025, 6, 15);
          MockableDate.setTestNow(today);

          final user = AppUserBuilder()
              .withId('test-user-id')
              .withCreatedAt(today)
              .build();

          when(
            () => mockAuthRepository.authStateChanges,
          ).thenAnswer((_) => Stream.value('test-user-id'));
          when(
            () => mockUserRepository.getStream(),
          ).thenReturn(Success(Stream.value(<AppUser>[user])));
          when(
            () => mockHabitRepository.getHydratedStream(),
          ).thenReturn(Success(Stream.value(<Habit>[])));
          when(
            () => mockJournalEntryRepository.getHydratedStream(),
          ).thenReturn(Success(Stream.value(<JournalEntry>[])));
          when(
            () => mockDayChangeService.dayChangeStream,
          ).thenAnswer((_) => Stream.value(today));

          // Act
          final result = await usecase(NoParams());
          final stream = (result as Success<Stream<RealLifeStats>>).value;
          final stats = await stream.first;

          // Assert
          expect(stats.strength, equals(50));
          expect(stats.intelligence, equals(50));
          expect(stats.social, equals(50));
          expect(stats.vitality, equals(50));
          expect(stats.clarity, equals(50));
        },
      );

      test(
        'emits RealLifeStats with stat gains from completion logs',
        () async {
          // Arrange
          final today = DateTime(2025, 6, 15);
          MockableDate.setTestNow(today);

          final user = AppUserBuilder()
              .withId('test-user-id')
              .withCreatedAt(today)
              .build();

          final completionLog = HabitCompletionLogBuilder()
              .withGainedStrength(5)
              .withGainedIntelligence(3)
              .withLogTime(today)
              .build();

          final habit = HabitBuilder().withCompletionLogs([
            completionLog,
          ]).build();

          when(
            () => mockAuthRepository.authStateChanges,
          ).thenAnswer((_) => Stream.value('test-user-id'));
          when(
            () => mockUserRepository.getStream(),
          ).thenReturn(Success(Stream.value(<AppUser>[user])));
          when(
            () => mockHabitRepository.getHydratedStream(),
          ).thenReturn(Success(Stream.value(<Habit>[habit])));
          when(
            () => mockJournalEntryRepository.getHydratedStream(),
          ).thenReturn(Success(Stream.value(<JournalEntry>[])));
          when(
            () => mockDayChangeService.dayChangeStream,
          ).thenAnswer((_) => Stream.value(today));

          // Act
          final result = await usecase(NoParams());
          final stream = (result as Success<Stream<RealLifeStats>>).value;
          final stats = await stream.first;

          // Assert
          expect(stats.strength, equals(55));
          expect(stats.intelligence, equals(53));
          expect(stats.social, equals(50));
          expect(stats.vitality, equals(50));
          expect(stats.clarity, equals(50));
        },
      );

      test(
        'emits RealLifeStats with daily penalty for past days without activity',
        () async {
          // Arrange
          // 2 past days, -1 per stat per day
          final registrationDate = DateTime(2025, 6, 13);
          final today = DateTime(2025, 6, 15);
          MockableDate.setTestNow(today);

          final user = AppUserBuilder()
              .withId('test-user-id')
              .withCreatedAt(registrationDate)
              .build();

          when(
            () => mockAuthRepository.authStateChanges,
          ).thenAnswer((_) => Stream.value('test-user-id'));
          when(
            () => mockUserRepository.getStream(),
          ).thenReturn(Success(Stream.value(<AppUser>[user])));
          when(
            () => mockHabitRepository.getHydratedStream(),
          ).thenReturn(Success(Stream.value(<Habit>[])));
          when(
            () => mockJournalEntryRepository.getHydratedStream(),
          ).thenReturn(Success(Stream.value(<JournalEntry>[])));
          when(
            () => mockDayChangeService.dayChangeStream,
          ).thenAnswer((_) => Stream.value(today));

          // Act
          final result = await usecase(NoParams());
          final stream = (result as Success<Stream<RealLifeStats>>).value;
          final stats = await stream.first;

          // Assert
          expect(stats.strength, equals(48));
          expect(stats.intelligence, equals(48));
          expect(stats.social, equals(48));
          expect(stats.vitality, equals(48));
          expect(stats.clarity, equals(48));
        },
      );

      test(
        'emits RealLifeStats with empty values when user list is empty',
        () async {
          // Arrange
          MockableDate.setTestNow(DateTime(2025, 6, 15));

          when(
            () => mockAuthRepository.authStateChanges,
          ).thenAnswer((_) => Stream.value('test-user-id'));
          when(
            () => mockUserRepository.getStream(),
          ).thenReturn(Success(Stream.value(<AppUser>[])));
          when(
            () => mockHabitRepository.getHydratedStream(),
          ).thenReturn(Success(Stream.value(<Habit>[])));
          when(
            () => mockJournalEntryRepository.getHydratedStream(),
          ).thenReturn(Success(Stream.value(<JournalEntry>[])));
          when(
            () => mockDayChangeService.dayChangeStream,
          ).thenAnswer((_) => Stream.value(DateTime(2025, 6, 15)));

          // Act
          final result = await usecase(NoParams());
          final stream = (result as Success<Stream<RealLifeStats>>).value;
          final stats = await stream.first;

          // Assert
          expect(stats.strength, equals(50));
          expect(stats.intelligence, equals(50));
          expect(stats.social, equals(50));
          expect(stats.vitality, equals(50));
          expect(stats.clarity, equals(50));
        },
      );
    });
  });
}
