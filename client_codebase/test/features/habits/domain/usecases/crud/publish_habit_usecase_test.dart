import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/usecases/crud/publish_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_habit_banner_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/publish_habit_dto.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/remote/dto/habits/publish_habit_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/publish_habit_response_dto.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

class MockUpdateHabitBannerUseCase extends Mock
    implements UpdateHabitBannerUseCase {}

void main() {
  late PublishHabitUseCase usecase;
  late MockRemoteDbDataSource mockRemoteDbDataSource;
  late MockPremadeHabitRepository mockPremadeHabitRepository;
  late MockHabitRepository mockHabitRepository;
  late MockHabitUnitRepository mockHabitUnitRepository;
  late MockHabitIntervalRepository mockHabitIntervalRepository;
  late MockUpdateHabitBannerUseCase mockUpdateHabitBannerUseCase;

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(
      const PublishHabitRequestDto(
        habitName: '',
        description: '',
        isBadHabit: false,
        iconCode: '',
        categoryType: HabitCategoryType.fitness,
        habitUnit: PublishHabitUnitDataDto(
          id: '',
          name: '',
          unitType: UnitType.custom,
          isGlobal: false,
        ),
        habitInterval: PublishHabitIntervalDataDto(
          goalIntervalType: GoalIntervalType.perDay,
          showHabitIntervalType: ShowHabitIntervalType.daily,
          showHabitOnDays: '1111111',
          completionGoal: 1,
          habitUnitId: '',
          goalUnitId: '',
        ),
      ),
    );
    registerFallbackValue(
      UpdateHabitBannerDto(
        premadeHabitId: '',
        imageData: Uint8List(0),
        contentType: '',
      ),
    );
  });

  setUp(() {
    mockRemoteDbDataSource = MockRemoteDbDataSource();
    mockPremadeHabitRepository = MockPremadeHabitRepository();
    mockHabitRepository = MockHabitRepository();
    mockHabitUnitRepository = MockHabitUnitRepository();
    mockHabitIntervalRepository = MockHabitIntervalRepository();
    mockUpdateHabitBannerUseCase = MockUpdateHabitBannerUseCase();

    final mockAuthRepository = MockAuthRepository();
    when(mockAuthRepository.isCurrentUserAnonymous).thenReturn(false);
    usecase = PublishHabitUseCase(
      mockRemoteDbDataSource,
      mockPremadeHabitRepository,
      mockHabitRepository,
      mockHabitUnitRepository,
      mockHabitIntervalRepository,
      mockUpdateHabitBannerUseCase,
      mockAuthRepository,
    );
  });

  group('PublishHabitUseCase', () {
    final interval = HabitIntervalBuilder()
        .withId('interval-1')
        .withHabitUnitId('unit-1')
        .withGoalUnitId('goal-unit-1')
        .build();

    final habit = HabitBuilder()
        .withId('habit-1')
        .withName('Test Habit')
        .withDescription('Test description')
        .withHabitUnit(HabitUnitBuilder().withId('unit-1').build())
        .withIntervals([interval])
        .build();

    final dto = PublishHabitDto(
      habit: habit,
      imageData: Uint8List.fromList([1, 2, 3]),
      contentType: 'image/jpeg',
    );

    test('returns Success when API returns success=true', () async {
      // Arrange
      const publishResponse = PublishHabitResponseDto(
        premadeHabitId: 'premade-1',
      );

      when(
        () => mockRemoteDbDataSource.publishHabit(any()),
      ).thenAnswer((_) async => const Success(publishResponse));

      when(
        () => mockUpdateHabitBannerUseCase(any()),
      ).thenAnswer((_) async => const Success(null));

      when(
        () => mockRemoteDbDataSource.getPremadeHabitById(any()),
      ).thenAnswer((_) async => const Failure('not found'));

      when(
        () => mockHabitRepository.update(any()),
      ).thenAnswer((_) async => Success(HabitBuilder().build()));

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Success<PublishHabitResponseDto>>());
      verify(() => mockRemoteDbDataSource.publishHabit(any())).called(1);
      verify(() => mockUpdateHabitBannerUseCase(any())).called(1);
    });

    test('returns Failure when habit has no current interval', () async {
      // Arrange
      final habitWithoutIntervals = HabitBuilder()
          .withId('habit-no-interval')
          .withIntervals([])
          .build();

      final dtoNoInterval = PublishHabitDto(
        habit: habitWithoutIntervals,
        imageData: Uint8List.fromList([1, 2, 3]),
        contentType: 'image/jpeg',
      );

      // Act
      final result = await usecase(dtoNoInterval);

      // Assert
      expect(result, isA<Failure<PublishHabitResponseDto>>());
      verifyNever(() => mockRemoteDbDataSource.publishHabit(any()));
    });

    test('returns Failure when API call fails', () async {
      // Arrange
      when(
        () => mockRemoteDbDataSource.publishHabit(any()),
      ).thenAnswer((_) async => const Failure('network error'));

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Failure<PublishHabitResponseDto>>());
    });

    test('returns Failure when unexpected exception occurs', () async {
      // Arrange
      when(
        () => mockRemoteDbDataSource.publishHabit(any()),
      ).thenThrow(Exception('Unexpected'));

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Failure<PublishHabitResponseDto>>());
    });
  });
}
