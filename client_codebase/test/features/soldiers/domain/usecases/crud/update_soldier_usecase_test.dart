import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/usecases/crud/update_soldier_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late UpdateSoldierUseCase usecase;
  late MockSoldierRepository mockRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockRepository = MockSoldierRepository();
    usecase = UpdateSoldierUseCase(mockRepository);
  });

  group('UpdateSoldierUseCase', () {
    final existingSoldier = SoldierBuilder()
        .withId('soldier-1')
        .withName('Old Name')
        .build();

    final dto = SoldierUpdateDtoBuilder()
        .withSoldierId('soldier-1')
        .withName('New Name')
        .build();

    group('when all dependencies succeed', () {
      test('returns Success', () async {
        // Arrange
        when(
          () => mockRepository.getById(any()),
        ).thenAnswer((_) async => Success(existingSoldier));
        when(
          () => mockRepository.update(any()),
        ).thenAnswer((_) async => Success(SoldierBuilder().build()));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<Soldier>>());
        verify(() => mockRepository.getById('soldier-1')).called(1);
        verify(() => mockRepository.update(any())).called(1);
      });

      test('updates soldier with correct name from DTO', () async {
        // Arrange
        when(
          () => mockRepository.getById(any()),
        ).thenAnswer((_) async => Success(existingSoldier));

        Soldier? capturedSoldier;
        when(() => mockRepository.update(any())).thenAnswer((inv) {
          capturedSoldier = inv.positionalArguments[0] as Soldier;
          return Future.value(Success(capturedSoldier!));
        });

        // Act
        await usecase(dto);

        // Assert
        expect(capturedSoldier, isNotNull);
        expect(capturedSoldier!.name, 'New Name');
        expect(capturedSoldier!.id, 'soldier-1');
      });
    });

    group('when getById fails', () {
      test('returns Failure and does not update', () async {
        // Arrange
        when(
          () => mockRepository.getById(any()),
        ).thenAnswer((_) async => const Failure('not found'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<Soldier>>());
        verifyNever(() => mockRepository.update(any()));
      });
    });

    group('when update fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockRepository.getById(any()),
        ).thenAnswer((_) async => Success(existingSoldier));
        when(
          () => mockRepository.update(any()),
        ).thenAnswer((_) async => const Failure('update error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<Soldier>>());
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
        expect(result, isA<Failure<Soldier>>());
      });
    });
  });
}
