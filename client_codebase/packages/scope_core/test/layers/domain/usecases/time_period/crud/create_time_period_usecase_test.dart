import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/usecases/time_period/crud/create_time_period_usecase.dart';
import 'package:scope_core/layers/domain/usecases/time_period/dto/time_period_dto.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late MockTimePeriodRepository mockTimePeriodRepository;
  late CreateTimePeriodUsecase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockTimePeriodRepository = MockTimePeriodRepository();
    useCase = CreateTimePeriodUsecase(mockTimePeriodRepository);
  });

  group('CreateTimePeriodUsecase', () {
    final testDate = DateTime(2025);
    final expectedId = TimePeriod.generateId(
      timePeriodType: TimePeriodType.day,
      timeValue: testDate,
    );

    test(
      'should return Success when time period is created successfully',
      () async {
        // Arrange
        final dto = TimePeriodDto(
          timePeriodValue: testDate,
          timePeriodType: TimePeriodType.day,
        );

        when(() => mockTimePeriodRepository.create(any())).thenAnswer(
          (_) async => Success(
            TimePeriod(
              id: expectedId,
              timePeriodType: TimePeriodType.day,
              timeValue: testDate,
              isDeleted: false,
            ),
          ),
        );

        // Act
        final result = await useCase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockTimePeriodRepository.create(any())).called(1);
      },
    );

    test('should return Failure when repository create fails', () async {
      // Arrange
      final dto = TimePeriodDto(
        timePeriodValue: testDate,
        timePeriodType: TimePeriodType.day,
      );

      when(
        () => mockTimePeriodRepository.create(any()),
      ).thenAnswer((_) async => const Failure('Database error'));

      // Act
      final result = await useCase(dto);

      // Assert
      expect(result, isA<Failure<void>>());
      verify(() => mockTimePeriodRepository.create(any())).called(1);
    });

    test('should generate correct global time period ID', () async {
      // Arrange
      final dto = TimePeriodDto(
        timePeriodValue: testDate,
        timePeriodType: TimePeriodType.day,
      );

      when(() => mockTimePeriodRepository.create(any())).thenAnswer(
        (_) async => Success(
          TimePeriod(
            id: expectedId,
            timePeriodType: TimePeriodType.day,
            timeValue: testDate,
            isDeleted: false,
          ),
        ),
      );

      // Act
      await useCase(dto);

      // Assert - Verify the created time period has the correct global ID format
      final captured = verify(
        () => mockTimePeriodRepository.create(captureAny()),
      ).captured;
      final createdTimePeriod = captured.first as TimePeriod;
      expect(createdTimePeriod.id, 'time_period_day_01-01-2025');
    });
  });
}
