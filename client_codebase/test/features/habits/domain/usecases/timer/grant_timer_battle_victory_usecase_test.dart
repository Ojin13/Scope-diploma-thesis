import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/usecases/timer/grant_timer_battle_victory_usecase.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late GrantTimerBattleVictoryUseCase usecase;
  late MockHabitCompletionLogRepository mockCompletionLogRepository;
  late MockHabitRepository mockHabitRepository;

  const habitId = 'habit-1';
  // Noon so subtracting a few hours stays inside the same calendar day.
  final today = DateTime(2026, 4, 25, 12);

  setUp(() {
    mockCompletionLogRepository = MockHabitCompletionLogRepository();
    mockHabitRepository = MockHabitRepository();
    usecase = GrantTimerBattleVictoryUseCase(
      mockCompletionLogRepository,
      mockHabitRepository,
    );
    MockableDate.setTestNow(today);
  });

  tearDown(MockableDate.resetTestNow);

  setUpAll(() {
    registerFallbackValue(HabitCompletionLogBuilder().build());
  });

  Habit buildHabitWithLogs(List<HabitCompletionLog> logs) {
    return HabitBuilder().withId(habitId).withCompletionLogs(logs).build();
  }

  void stubGetHydratedStream(List<Habit> habits) {
    when(
      mockHabitRepository.getHydratedStream,
    ).thenReturn(Success(Stream.value(habits)));
  }

  void stubLogSnapshot(List<HabitCompletionLog> logs) {
    when(
      mockCompletionLogRepository.getSnapshot,
    ).thenAnswer((_) async => Success(logs));
  }

  group('GrantTimerBattleVictoryUseCase', () {
    test(
      'returns 0 when a previous fight today already burned the slot',
      () async {
        final earlierLog = HabitCompletionLogBuilder()
            .withId('log-1')
            .withHabitId(habitId)
            .withLogTime(today.subtract(const Duration(hours: 2)))
            .withWonTimerBattle()
            .build();
        final freshLog = HabitCompletionLogBuilder()
            .withId('log-2')
            .withHabitId(habitId)
            .withLogTime(today)
            .build();
        stubGetHydratedStream([
          buildHabitWithLogs([earlierLog, freshLog]),
        ]);
        stubLogSnapshot([earlierLog, freshLog]);

        final result = await usecase(habitId);

        expect(result, isA<Success<int>>());
        expect(result.getValue(), 0);
        verifyNever(() => mockCompletionLogRepository.update(any()));
      },
    );

    test('returns Failure when no completion log exists for today', () async {
      final yesterday = today.subtract(const Duration(days: 1));
      final oldLog = HabitCompletionLogBuilder()
          .withId('log-old')
          .withHabitId(habitId)
          .withLogTime(yesterday)
          .build();
      stubGetHydratedStream([
        buildHabitWithLogs([oldLog]),
      ]);
      stubLogSnapshot([oldLog]);

      final result = await usecase(habitId);

      expect(result, isA<Failure<int>>());
      verifyNever(() => mockCompletionLogRepository.update(any()));
    });

    test(
      'updates the most recent log today with bonus XP and wonTimerBattle=true',
      () async {
        final morningLog = HabitCompletionLogBuilder()
            .withId('log-morning')
            .withHabitId(habitId)
            .withLogTime(today.subtract(const Duration(hours: 4)))
            .build();
        final freshLog = HabitCompletionLogBuilder()
            .withId('log-fresh')
            .withHabitId(habitId)
            .withLogTime(today)
            .build();
        stubGetHydratedStream([
          buildHabitWithLogs([morningLog, freshLog]),
        ]);
        stubLogSnapshot([morningLog, freshLog]);

        HabitCompletionLog? updatedLog;
        when(
          () => mockCompletionLogRepository.update(any()),
        ).thenAnswer((invocation) async {
          updatedLog =
              invocation.positionalArguments.first as HabitCompletionLog;
          return Success(updatedLog!);
        });

        final result = await usecase(habitId);

        expect(result, isA<Success<int>>());
        final bonus = result.getValue()!;
        expect(bonus, greaterThan(0));
        expect(updatedLog, isNotNull);
        expect(updatedLog!.id, 'log-fresh');
        expect(updatedLog!.wonTimerBattle, isTrue);
        expect(
          updatedLog!.gainedExperience,
          freshLog.gainedExperience + bonus,
        );
      },
    );

    test('returns Failure when habit cannot be loaded', () async {
      stubGetHydratedStream([]);

      final result = await usecase(habitId);

      expect(result, isA<Failure<int>>());
    });

    test('returns Failure when repository update fails', () async {
      final freshLog = HabitCompletionLogBuilder()
          .withId('log-fresh')
          .withHabitId(habitId)
          .withLogTime(today)
          .build();
      stubGetHydratedStream([
        buildHabitWithLogs([freshLog]),
      ]);
      stubLogSnapshot([freshLog]);
      when(
        () => mockCompletionLogRepository.update(any()),
      ).thenAnswer((_) async => const Failure('boom'));

      final result = await usecase(habitId);

      expect(result, isA<Failure<int>>());
    });
  });
}
