import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/usecases/crud/prepare_cached_premade_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/prepared_cached_habit_result.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/remote/dto/habits/get_all_custom_premade_habits_response_dto.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late PrepareCachedPremadeHabitUseCase usecase;
  late MockPremadeHabitRepository mockPremadeHabitRepository;
  late MockHabitUnitRepository mockHabitUnitRepository;
  late MockHabitIntervalRepository mockHabitIntervalRepository;
  late MockUnitOfWork mockUnitOfWork;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockPremadeHabitRepository = MockPremadeHabitRepository();
    mockHabitUnitRepository = MockHabitUnitRepository();
    mockHabitIntervalRepository = MockHabitIntervalRepository();
    mockUnitOfWork = MockUnitOfWork();

    usecase = PrepareCachedPremadeHabitUseCase(
      mockPremadeHabitRepository,
      mockHabitUnitRepository,
      mockHabitIntervalRepository,
      mockUnitOfWork,
    );
  });

  group('PrepareCachedPremadeHabitUseCase', () {
    final globalUnitDto = CustomPremadeHabitUnitDto(
      id: 'global-unit-1',
      name: 'Times',
      unitType: UnitType.times,
      isGlobal: true,
      isArchived: false,
      isTemplate: false,
      createdAt: DateTime(2025, 6, 15),
      updatedAt: DateTime.utc(2025, 6, 15),
      isDeleted: false,
    );

    final customUnitDto = CustomPremadeHabitUnitDto(
      id: 'custom-unit-1',
      name: 'Custom Reps',
      unitType: UnitType.custom,
      isGlobal: false,
      isArchived: false,
      isTemplate: true,
      createdAt: DateTime(2025, 6, 15),
      updatedAt: DateTime.utc(2025, 6, 15),
      isDeleted: false,
    );

    final intervalDto = CustomPremadeHabitIntervalDto(
      id: 'interval-1',
      goalIntervalType: GoalIntervalType.perDay,
      showHabitIntervalType: ShowHabitIntervalType.daily,
      showHabitOnDays: '1111111',
      startDate: DateTime(2025, 6, 15),
      completionGoal: 5,
      isGlobal: false,
      habitUnitId: 'global-unit-1',
      goalUnitId: 'goal-unit-1',
      createdAt: DateTime(2025, 6, 15),
      updatedAt: DateTime.utc(2025, 6, 15),
      isDeleted: false,
    );

    CustomPremadeHabitDto buildDto({CustomPremadeHabitUnitDto? unit}) {
      return CustomPremadeHabitDto(
        id: 'premade-1',
        name: 'Test Premade Habit',
        description: 'A test description',
        isBadHabit: false,
        acceptedUnitType: UnitType.times,
        unitId: (unit ?? globalUnitDto).id,
        intervalId: 'interval-1',
        categoryType: HabitCategoryType.fitness,
        iconCode: 'icon-1',
        numberOfUsers: 10,
        authorId: 'author-1',
        createdAt: DateTime(2025, 6, 15),
        updatedAt: DateTime.utc(2025, 6, 15),
        isDeleted: false,
        unit: unit ?? globalUnitDto,
        interval: intervalDto,
      );
    }

    test('returns Success with global unit (no clone created)', () async {
      // Arrange
      final dto = buildDto(unit: globalUnitDto);

      when(
        () => mockHabitIntervalRepository.getByIdIncludingDeleted(any()),
      ).thenAnswer((_) async => const Failure('not found'));
      when(
        () => mockHabitIntervalRepository.create(any()),
      ).thenAnswer((_) async => Success(HabitIntervalBuilder().build()));

      when(
        () => mockPremadeHabitRepository.getByIdIncludingDeleted(any()),
      ).thenAnswer((_) async => const Failure('not found'));
      when(
        () => mockPremadeHabitRepository.create(any()),
      ).thenAnswer((_) async => Success(PremadeHabitBuilder().build()));

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Success<PreparedCachedHabitResult>>());
      final success = result as Success<PreparedCachedHabitResult>;
      expect(success.value.premadeHabitId, 'premade-1');
      expect(success.value.localUnit.isGlobal, true);

      verifyNever(() => mockHabitUnitRepository.create(any()));
    });

    test('returns Success with custom unit (creates clone)', () async {
      // Arrange
      final dto = buildDto(unit: customUnitDto);

      final clonedUnit = HabitUnitBuilder()
          .withId('cloned-unit-id')
          .withName('Custom Reps')
          .build();

      when(
        () => mockHabitUnitRepository.getByIdIncludingDeleted('custom-unit-1'),
      ).thenAnswer((_) async => const Failure('not found'));
      when(
        () => mockHabitUnitRepository.create(any()),
      ).thenAnswer((_) async => Success(clonedUnit));

      when(
        () => mockHabitIntervalRepository.getByIdIncludingDeleted(any()),
      ).thenAnswer((_) async => const Failure('not found'));
      when(
        () => mockHabitIntervalRepository.create(any()),
      ).thenAnswer((_) async => Success(HabitIntervalBuilder().build()));

      when(
        () => mockPremadeHabitRepository.getByIdIncludingDeleted(any()),
      ).thenAnswer((_) async => const Failure('not found'));
      when(
        () => mockPremadeHabitRepository.create(any()),
      ).thenAnswer((_) async => Success(PremadeHabitBuilder().build()));

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Success<PreparedCachedHabitResult>>());
      final success = result as Success<PreparedCachedHabitResult>;
      expect(success.value.premadeHabitId, 'premade-1');

      // template save plus clone, two create calls
      verify(() => mockHabitUnitRepository.create(any())).called(2);
    });

    test(
      'returns Failure when unit clone creation fails in transaction',
      () async {
        // Arrange
        final dto = buildDto(unit: customUnitDto);

        when(
          () =>
              mockHabitUnitRepository.getByIdIncludingDeleted('custom-unit-1'),
        ).thenAnswer((_) async => const Failure('not found'));

        // first create succeeds for the template, second fails for the clone
        var createCallCount = 0;
        when(() => mockHabitUnitRepository.create(any())).thenAnswer((_) async {
          createCallCount++;
          if (createCallCount == 1) {
            return Success(HabitUnitBuilder().build());
          }
          return const Failure('Failed to create local unit clone');
        });

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<PreparedCachedHabitResult>>());
      },
    );

    test('returns Failure when unexpected exception occurs', () async {
      // Arrange
      final dto = buildDto(unit: globalUnitDto);

      when(
        () => mockHabitIntervalRepository.getByIdIncludingDeleted(any()),
      ).thenThrow(Exception('Unexpected DB error'));

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Failure<PreparedCachedHabitResult>>());
    });
  });
}
