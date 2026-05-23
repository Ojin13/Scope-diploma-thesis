import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/usecases/crud/check_habit_slot_limit_usecase.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/experience_service.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late CheckHabitSlotLimitUseCase useCase;
  late MockHabitRepository mockHabitRepository;
  late MockUserRepository mockUserRepository;
  late MockAuthRepository mockAuthRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockHabitRepository = MockHabitRepository();
    mockUserRepository = MockUserRepository();
    mockAuthRepository = MockAuthRepository();

    useCase = CheckHabitSlotLimitUseCase(
      mockHabitRepository,
      mockUserRepository,
      mockAuthRepository,
    );

    when(
      () => mockAuthRepository.getCurrentUserIdOrThrow(),
    ).thenReturn('test-user-id');
  });

  group('CheckHabitSlotLimitUseCase', () {
    test('returns true when habit count is below the limit', () async {
      // Level 1 (0 XP) → limit is 5
      when(() => mockUserRepository.getById('test-user-id')).thenAnswer(
        (_) async => Success(AppUserBuilder().withExpAmount(0).build()),
      );
      when(() => mockHabitRepository.getSnapshot()).thenAnswer(
        (_) async => Success(
          List.generate(3, (i) => HabitBuilder().withId('habit-$i').build()),
        ),
      );

      final result = await useCase(NoParams());

      expect(result, isA<Success<bool>>());
      expect((result as Success<bool>).value, isTrue);
    });

    test('returns false when habit count equals the limit', () async {
      // Level 1 (0 XP) → limit is 8
      when(() => mockUserRepository.getById('test-user-id')).thenAnswer(
        (_) async => Success(AppUserBuilder().withExpAmount(0).build()),
      );
      when(() => mockHabitRepository.getSnapshot()).thenAnswer(
        (_) async => Success(
          List.generate(8, (i) => HabitBuilder().withId('habit-$i').build()),
        ),
      );

      final result = await useCase(NoParams());

      expect(result, isA<Success<bool>>());
      expect((result as Success<bool>).value, isFalse);
    });

    test('returns false when habit count exceeds the limit', () async {
      // Level 1 (0 XP) → limit is 8
      when(() => mockUserRepository.getById('test-user-id')).thenAnswer(
        (_) async => Success(AppUserBuilder().withExpAmount(0).build()),
      );
      when(() => mockHabitRepository.getSnapshot()).thenAnswer(
        (_) async => Success(
          List.generate(10, (i) => HabitBuilder().withId('habit-$i').build()),
        ),
      );

      final result = await useCase(NoParams());

      expect(result, isA<Success<bool>>());
      expect((result as Success<bool>).value, isFalse);
    });

    test('returns true (unlimited) for level 12+', () async {
      // Level 12 requires 3300 XP (50 * 11 * 12 / 2)
      final expForLevel12 = ExperienceService.calculateExpForLevel(12);
      when(() => mockUserRepository.getById('test-user-id')).thenAnswer(
        (_) async =>
            Success(AppUserBuilder().withExpAmount(expForLevel12).build()),
      );

      final result = await useCase(NoParams());

      expect(result, isA<Success<bool>>());
      expect((result as Success<bool>).value, isTrue);
      // Should not even call getSnapshot since limit is null
      verifyNever(() => mockHabitRepository.getSnapshot());
    });

    test('respects level-based limit at level 5', () async {
      // Level 5 requires 500 XP, limit is 8
      final expForLevel5 = ExperienceService.calculateExpForLevel(5);
      when(() => mockUserRepository.getById('test-user-id')).thenAnswer(
        (_) async =>
            Success(AppUserBuilder().withExpAmount(expForLevel5).build()),
      );
      when(() => mockHabitRepository.getSnapshot()).thenAnswer(
        (_) async => Success(
          List.generate(7, (i) => HabitBuilder().withId('habit-$i').build()),
        ),
      );

      final result = await useCase(NoParams());

      expect(result, isA<Success<bool>>());
      expect((result as Success<bool>).value, isTrue);
    });

    test('returns Failure when user fetch fails', () async {
      when(() => mockUserRepository.getById('test-user-id')).thenAnswer(
        (_) async => const Failure('User not found'),
      );

      final result = await useCase(NoParams());

      expect(result, isA<Failure<bool>>());
    });

    test('returns Failure when habit snapshot fails', () async {
      when(() => mockUserRepository.getById('test-user-id')).thenAnswer(
        (_) async => Success(AppUserBuilder().withExpAmount(0).build()),
      );
      when(() => mockHabitRepository.getSnapshot()).thenAnswer(
        (_) async => const Failure('Database error'),
      );

      final result = await useCase(NoParams());

      expect(result, isA<Failure<bool>>());
    });
  });
}
