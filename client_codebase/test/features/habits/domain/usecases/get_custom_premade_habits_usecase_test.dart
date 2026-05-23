import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/usecases/dto/get_custom_premade_habits_params.dart';
import 'package:scope/features/habits/domain/usecases/get_custom_premade_habits_usecase.dart';
import 'package:scope_core/layers/data/remote/dto/habits/get_all_custom_premade_habits_response_dto.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GetCustomPremadeHabitsUseCase usecase;
  late MockRemoteDbDataSource mockRemoteDbDataSource;
  late MockInMemoryCustomHabitRepository mockCache;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockRemoteDbDataSource = MockRemoteDbDataSource();
    mockCache = MockInMemoryCustomHabitRepository();
    usecase = GetCustomPremadeHabitsUseCase(mockRemoteDbDataSource, mockCache);
  });

  group('GetCustomPremadeHabitsUseCase', () {
    group('when cache is valid and not empty', () {
      test('returns cached habits without API call', () async {
        // Arrange
        const params = GetCustomPremadeHabitsParams();
        when(() => mockCache.isCacheValid).thenReturn(true);
        when(() => mockCache.isEmpty).thenReturn(false);
        when(() => mockCache.habits).thenReturn({});

        // Act
        final result = await usecase(params);

        // Assert
        expect(result, isA<Success<List<CustomPremadeHabitDto>>>());
        verifyNever(() => mockRemoteDbDataSource.getAllCustomPremadeHabits());
      });
    });

    group('when cache is invalid', () {
      test('fetches from API and updates cache', () async {
        // Arrange
        const params = GetCustomPremadeHabitsParams();
        when(() => mockCache.isCacheValid).thenReturn(false);
        when(
          () => mockRemoteDbDataSource.getAllCustomPremadeHabits(),
        ).thenAnswer(
          (_) async =>
              const Success(GetAllCustomPremadeHabitsResponseDto(habits: [])),
        );
        when(() => mockCache.updateCache(any())).thenReturn(null);

        // Act
        final result = await usecase(params);

        // Assert
        expect(result, isA<Success<List<CustomPremadeHabitDto>>>());
        verify(
          () => mockRemoteDbDataSource.getAllCustomPremadeHabits(),
        ).called(1);
        verify(() => mockCache.updateCache(any())).called(1);
      });
    });

    group('when forceRefresh is true', () {
      test('clears cache and fetches from API', () async {
        // Arrange
        const params = GetCustomPremadeHabitsParams(forceRefresh: true);
        when(() => mockCache.clear()).thenReturn(null);
        when(() => mockCache.isCacheValid).thenReturn(false);
        when(
          () => mockRemoteDbDataSource.getAllCustomPremadeHabits(),
        ).thenAnswer(
          (_) async =>
              const Success(GetAllCustomPremadeHabitsResponseDto(habits: [])),
        );
        when(() => mockCache.updateCache(any())).thenReturn(null);

        // Act
        final result = await usecase(params);

        // Assert
        expect(result, isA<Success<List<CustomPremadeHabitDto>>>());
        verify(() => mockCache.clear()).called(1);
      });
    });

    group('when API fails', () {
      test('returns Failure', () async {
        // Arrange
        const params = GetCustomPremadeHabitsParams();
        when(() => mockCache.isCacheValid).thenReturn(false);
        when(
          () => mockRemoteDbDataSource.getAllCustomPremadeHabits(),
        ).thenAnswer((_) async => const Failure('network error'));

        // Act
        final result = await usecase(params);

        // Assert
        expect(result, isA<Failure<List<CustomPremadeHabitDto>>>());
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        const params = GetCustomPremadeHabitsParams();
        when(() => mockCache.isCacheValid).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(params);

        // Assert
        expect(result, isA<Failure<List<CustomPremadeHabitDto>>>());
      });
    });
  });
}
