import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_habit_unit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_unit_update_dto.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late UpdateHabitUnitUseCase usecase;
  late MockHabitUnitRepository mockRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockRepository = MockHabitUnitRepository();
    usecase = UpdateHabitUnitUseCase(mockRepository);
  });

  group('UpdateHabitUnitUseCase', () {
    const dto = HabitUnitUpdateDto(id: 'unit-1', name: 'Kilometers');

    final existingUnit = HabitUnitBuilder()
        .withId('unit-1')
        .withName('Steps')
        .build();

    group('when all succeeds', () {
      test('returns Success with updated unit', () async {
        // Arrange
        when(
          () => mockRepository.getById(any()),
        ).thenAnswer((_) async => Success(existingUnit));
        when(
          () => mockRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(<HabitUnit>[existingUnit]));
        when(() => mockRepository.update(any())).thenAnswer(
          (_) async =>
              Success(HabitUnitBuilder().withName('Kilometers').build()),
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<HabitUnit>>());
        verify(() => mockRepository.update(any())).called(1);
      });

      test('updates name correctly', () async {
        // Arrange
        when(
          () => mockRepository.getById(any()),
        ).thenAnswer((_) async => Success(existingUnit));
        when(
          () => mockRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(<HabitUnit>[existingUnit]));

        HabitUnit? capturedUnit;
        when(() => mockRepository.update(any())).thenAnswer((inv) {
          capturedUnit = inv.positionalArguments[0] as HabitUnit;
          return Future.value(Success(capturedUnit!));
        });

        // Act
        await usecase(dto);

        // Assert
        expect(capturedUnit, isNotNull);
        expect(capturedUnit!.name, 'Kilometers');
      });
    });

    group('when duplicate name exists', () {
      test('returns Failure and does not update', () async {
        // Arrange
        final otherUnit = HabitUnitBuilder()
            .withId('unit-2')
            .withName('Kilometers')
            .build();
        when(
          () => mockRepository.getById(any()),
        ).thenAnswer((_) async => Success(existingUnit));
        when(
          () => mockRepository.getSnapshot(),
        ).thenAnswer((_) async => Success([existingUnit, otherUnit]));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<HabitUnit>>());
        verifyNever(() => mockRepository.update(any()));
      });

      test('allows same name for the same unit (self-update)', () async {
        // Arrange
        final selfUnit = HabitUnitBuilder()
            .withId('unit-1')
            .withName('kilometers')
            .build();
        when(
          () => mockRepository.getById(any()),
        ).thenAnswer((_) async => Success(existingUnit));
        when(
          () => mockRepository.getSnapshot(),
        ).thenAnswer((_) async => Success([selfUnit]));
        when(
          () => mockRepository.update(any()),
        ).thenAnswer((_) async => Success(HabitUnitBuilder().build()));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<HabitUnit>>());
      });
    });

    group('when getById fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockRepository.getById(any()),
        ).thenAnswer((_) async => const Failure('not found'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<HabitUnit>>());
      });
    });

    group('when update fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockRepository.getById(any()),
        ).thenAnswer((_) async => Success(existingUnit));
        when(
          () => mockRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(<HabitUnit>[existingUnit]));
        when(
          () => mockRepository.update(any()),
        ).thenAnswer((_) async => const Failure('update error'));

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
          () => mockRepository.getById(any()),
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<HabitUnit>>());
      });
    });
  });
}
