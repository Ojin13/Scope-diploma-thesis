import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/usecases/crud/apply_stats_usecase.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late ApplyStatsUseCase usecase;
  late MockSoldierRepository mockRepository;
  late MockAnalyticsService mockAnalyticsService;
  late MockCompleteChecklistItemUseCase mockCompleteChecklistItemUseCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockRepository = MockSoldierRepository();
    mockAnalyticsService = MockAnalyticsService();
    mockCompleteChecklistItemUseCase = MockCompleteChecklistItemUseCase();
    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockCompleteChecklistItemUseCase(any()),
    ).thenAnswer((_) async => const Success(null));
    usecase = ApplyStatsUseCase(
      mockRepository,
      mockAnalyticsService,
      mockCompleteChecklistItemUseCase,
    );
  });

  group('ApplyStatsUseCase', () {
    final existingSoldier = SoldierBuilder()
        .withId('soldier-1')
        .withSoldierClass(SoldierClassType.knight)
        .withArmor(4)
        .withStrength(3)
        .withIntelligence(1)
        .withSpeed(4)
        .withLuck(1)
        .withVitality(4)
        .build();

    group('when stats are valid and repository succeeds', () {
      test('returns Success', () async {
        // Arrange
        final dto = ApplyStatsDtoBuilder()
            .withSoldierId('soldier-1')
            .withSoldierClass(SoldierClassType.knight)
            .withLevel(5)
            .withArmor(6)
            .withStrength(5)
            .withIntelligence(1)
            .withSpeed(4)
            .withLuck(1)
            .withVitality(4)
            .build();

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

      test('applies correct stat values to soldier', () async {
        // Arrange
        final dto = ApplyStatsDtoBuilder()
            .withSoldierId('soldier-1')
            .withSoldierClass(SoldierClassType.knight)
            .withLevel(5)
            .withArmor(6)
            .withStrength(5)
            .withIntelligence(1)
            .withSpeed(4)
            .withLuck(1)
            .withVitality(4)
            .build();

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
        expect(capturedSoldier!.armor, 6);
        expect(capturedSoldier!.strength, 5);
        expect(capturedSoldier!.intelligence, 1);
        expect(capturedSoldier!.speed, 4);
        expect(capturedSoldier!.luck, 1);
        expect(capturedSoldier!.vitality, 4);
      });
    });

    group('validation', () {
      test('returns Failure when stats below initial values', () async {
        // Arrange
        final dto = ApplyStatsDtoBuilder()
            .withSoldierId('soldier-1')
            .withSoldierClass(SoldierClassType.knight)
            .withLevel(5)
            .withArmor(3)
            .withStrength(3)
            .withIntelligence(1)
            .withSpeed(4)
            .withLuck(1)
            .withVitality(4)
            .build();

        when(
          () => mockRepository.getById(any()),
        ).thenAnswer((_) async => Success(existingSoldier));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<Soldier>>());
        verifyNever(() => mockRepository.update(any()));
      });

      test('returns Failure when any stat exceeds max stat value', () async {
        // Arrange
        final dto = ApplyStatsDtoBuilder()
            .withSoldierId('soldier-1')
            .withSoldierClass(SoldierClassType.knight)
            .withLevel(50)
            .withArmor(100)
            .withStrength(3)
            .withIntelligence(1)
            .withSpeed(4)
            .withLuck(1)
            .withVitality(4)
            .build();

        when(
          () => mockRepository.getById(any()),
        ).thenAnswer((_) async => Success(existingSoldier));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<Soldier>>());
        verifyNever(() => mockRepository.update(any()));
      });

      test(
        'returns Failure when total spent exceeds available skill points',
        () async {
          // Arrange
          final dto = ApplyStatsDtoBuilder()
              .withSoldierId('soldier-1')
              .withSoldierClass(SoldierClassType.knight)
              .withLevel(2)
              .withArmor(8)
              .withStrength(3)
              .withIntelligence(1)
              .withSpeed(4)
              .withLuck(1)
              .withVitality(4)
              .build();

          when(
            () => mockRepository.getById(any()),
          ).thenAnswer((_) async => Success(existingSoldier));
          when(
            () => mockRepository.update(any()),
          ).thenAnswer((_) async => Success(SoldierBuilder().build()));

          // Act
          final result = await usecase(dto);

          // Assert
          expect(result, isA<Failure<Soldier>>());
          verifyNever(() => mockRepository.update(any()));
        },
      );
    });

    group('when getById fails', () {
      test('returns Failure and does not update', () async {
        // Arrange
        final dto = ApplyStatsDtoBuilder()
            .withSoldierId('soldier-1')
            .withSoldierClass(SoldierClassType.knight)
            .withLevel(5)
            .withArmor(4)
            .withStrength(3)
            .withIntelligence(1)
            .withSpeed(4)
            .withLuck(1)
            .withVitality(4)
            .build();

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
        final dto = ApplyStatsDtoBuilder()
            .withSoldierId('soldier-1')
            .withSoldierClass(SoldierClassType.knight)
            .withLevel(5)
            .withArmor(4)
            .withStrength(3)
            .withIntelligence(1)
            .withSpeed(4)
            .withLuck(1)
            .withVitality(4)
            .build();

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
        final dto = ApplyStatsDtoBuilder()
            .withSoldierId('soldier-1')
            .withSoldierClass(SoldierClassType.knight)
            .withLevel(5)
            .withArmor(4)
            .withStrength(3)
            .withIntelligence(1)
            .withSpeed(4)
            .withLuck(1)
            .withVitality(4)
            .build();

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
