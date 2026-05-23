import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/usecases/crud/create_habit_unit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_unit_creation_dto.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late CreateHabitUnitUseCase usecase;
  late MockHabitUnitRepository mockRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockRepository = MockHabitUnitRepository();
    usecase = CreateHabitUnitUseCase(mockRepository);
  });

  group('CreateHabitUnitUseCase', () {
    const dto = HabitUnitCreationDto(name: 'Steps');

    group('when name is unique and create succeeds', () {
      test('returns Success with created unit', () async {
        // Arrange
        when(
          () => mockRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<HabitUnit>[]));
        when(
          () => mockRepository.create(any()),
        ).thenAnswer((_) async => Success(HabitUnitBuilder().build()));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<HabitUnit>>());
        verify(() => mockRepository.create(any())).called(1);
      });
    });

    group('when duplicate name exists', () {
      test('returns Failure and does not create', () async {
        // Arrange
        when(() => mockRepository.getSnapshot()).thenAnswer(
          (_) async => Success([HabitUnitBuilder().withName('Steps').build()]),
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<HabitUnit>>());
        verifyNever(() => mockRepository.create(any()));
      });

      test('is case-insensitive', () async {
        // Arrange
        when(() => mockRepository.getSnapshot()).thenAnswer(
          (_) async => Success([HabitUnitBuilder().withName('STEPS').build()]),
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<HabitUnit>>());
      });
    });

    group('when snapshot fails', () {
      test('proceeds with creation anyway', () async {
        // Arrange
        when(
          () => mockRepository.getSnapshot(),
        ).thenAnswer((_) async => const Failure('snapshot error'));
        when(
          () => mockRepository.create(any()),
        ).thenAnswer((_) async => Success(HabitUnitBuilder().build()));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<HabitUnit>>());
        verify(() => mockRepository.create(any())).called(1);
      });
    });

    group('when create fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<HabitUnit>[]));
        when(
          () => mockRepository.create(any()),
        ).thenAnswer((_) async => const Failure('create error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<HabitUnit>>());
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        when(
          () => mockRepository.getSnapshot(),
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<HabitUnit>>());
      });
    });
  });
}
