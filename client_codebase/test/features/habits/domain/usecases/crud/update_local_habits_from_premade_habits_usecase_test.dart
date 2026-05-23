import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_local_habits_from_premade_habits_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late UpdateLocalHabitsFromPremadeHabitsUseCase usecase;
  late MockHabitRepository mockHabitRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockHabitRepository = MockHabitRepository();
    usecase = UpdateLocalHabitsFromPremadeHabitsUseCase(mockHabitRepository);
  });

  group('UpdateLocalHabitsFromPremadeHabitsUseCase', () {
    test('returns Success immediately when input list is empty', () async {
      // Act
      final result = await usecase([]);

      // Assert
      expect(result, isA<Success<void>>());
      verifyNever(() => mockHabitRepository.getSnapshot());
    });

    test('updates local habits matching synced premade habits', () async {
      // Arrange
      final premadeHabit = PremadeHabitBuilder()
          .withId('premade-1')
          .withName('Updated Name')
          .withStatStrength(5)
          .withStatIntelligence(3)
          .withStatSocial(2)
          .withStatVitality(4)
          .withStatClarity(1)
          .withStatCharisma(6)
          .withStatWillpower(7)
          .build();

      final localHabit = HabitBuilder()
          .withId('habit-1')
          .withPremadeHabitId('premade-1')
          .withName('Old Name')
          .build();

      when(
        () => mockHabitRepository.getSnapshot(),
      ).thenAnswer((_) async => Success<List<Habit>>([localHabit]));
      when(
        () => mockHabitRepository.update(any()),
      ).thenAnswer((_) async => Success(HabitBuilder().build()));

      // Act
      final result = await usecase([premadeHabit]);

      // Assert
      expect(result, isA<Success<void>>());
      final captured =
          verify(
                () => mockHabitRepository.update(captureAny()),
              ).captured.single
              as Habit;
      expect(captured.name, 'Updated Name');
      expect(captured.statStrength, 5);
      expect(captured.statIntelligence, 3);
      expect(captured.statSocial, 2);
      expect(captured.statVitality, 4);
      expect(captured.statClarity, 1);
      expect(captured.statCharisma, 6);
      expect(captured.statWillpower, 7);
    });

    test('does not update published habits (original author copy)', () async {
      // Arrange
      final premadeHabit = PremadeHabitBuilder().withId('premade-1').build();

      final publishedHabit = HabitBuilder()
          .withId('habit-1')
          .withPremadeHabitId('premade-1')
          .published()
          .build();

      when(
        () => mockHabitRepository.getSnapshot(),
      ).thenAnswer((_) async => Success<List<Habit>>([publishedHabit]));

      // Act
      final result = await usecase([premadeHabit]);

      // Assert
      expect(result, isA<Success<void>>());
      verifyNever(() => mockHabitRepository.update(any()));
    });

    test('returns Success when no local habits match', () async {
      // Arrange
      final premadeHabit = PremadeHabitBuilder().withId('premade-1').build();

      final unrelatedHabit = HabitBuilder()
          .withId('habit-1')
          .build(); // no premadeHabitId

      when(
        () => mockHabitRepository.getSnapshot(),
      ).thenAnswer((_) async => Success<List<Habit>>([unrelatedHabit]));

      // Act
      final result = await usecase([premadeHabit]);

      // Assert
      expect(result, isA<Success<void>>());
      verifyNever(() => mockHabitRepository.update(any()));
    });

    test('returns Failure when getSnapshot fails', () async {
      // Arrange
      final premadeHabit = PremadeHabitBuilder().withId('premade-1').build();

      when(
        () => mockHabitRepository.getSnapshot(),
      ).thenAnswer((_) async => const Failure('snapshot error'));

      // Act
      final result = await usecase([premadeHabit]);

      // Assert
      expect(result, isA<Failure<void>>());
    });

    test('returns Failure when unexpected exception occurs', () async {
      // Arrange
      final premadeHabit = PremadeHabitBuilder().withId('premade-1').build();

      when(
        () => mockHabitRepository.getSnapshot(),
      ).thenThrow(Exception('Unexpected'));

      // Act
      final result = await usecase([premadeHabit]);

      // Assert
      expect(result, isA<Failure<void>>());
    });
  });
}
