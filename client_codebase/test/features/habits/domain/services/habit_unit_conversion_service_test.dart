import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/habits/domain/services/habit_unit_conversion_service.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';

import '../../../../helpers/builders/habit_completion_log_builder.dart';

void main() {
  group('HabitUnitConversionService', () {
    group('convertLogValueToGoalUnit', () {
      test('converts weight from grams to kilograms', () {
        // Arrange
        final log = HabitCompletionLogBuilder()
            .withLogValue(500)
            .withUnitId('unit_gram')
            .build();

        // Act
        final result = HabitUnitConversionService.convertLogValueToGoalUnit(
          goalUnitType: UnitType.weight,
          goalUnitId: 'unit_kg',
          log: log,
        );

        // Assert
        expect(result, 0.5);
      });

      test('converts time from minutes to hours', () {
        // Arrange
        final log = HabitCompletionLogBuilder()
            .withLogValue(120)
            .withUnitId('unit_minute')
            .build();

        // Act
        final result = HabitUnitConversionService.convertLogValueToGoalUnit(
          goalUnitType: UnitType.time,
          goalUnitId: 'unit_hour',
          log: log,
        );

        // Assert
        expect(result, 2.0);
      });

      test('returns logValue directly for custom unit type', () {
        // Arrange
        final log = HabitCompletionLogBuilder()
            .withLogValue(42)
            .withUnitId('custom_unit_id')
            .build();

        // Act
        final result = HabitUnitConversionService.convertLogValueToGoalUnit(
          goalUnitType: UnitType.custom,
          goalUnitId: 'custom_unit_id',
          log: log,
        );

        // Assert
        expect(result, 42.0);
      });

      test('returns logValue directly for times unit type', () {
        // Arrange
        final log = HabitCompletionLogBuilder()
            .withLogValue(7)
            .withUnitId('times_unit_id')
            .build();

        // Act
        final result = HabitUnitConversionService.convertLogValueToGoalUnit(
          goalUnitType: UnitType.times,
          goalUnitId: 'times_unit_id',
          log: log,
        );

        // Assert
        expect(result, 7.0);
      });

      test(
        'returns null when custom log unit id differs from goal unit id',
        () {
          final log = HabitCompletionLogBuilder()
              .withLogValue(5)
              .withUnitId('unit_minute')
              .build();

          final result = HabitUnitConversionService.convertLogValueToGoalUnit(
            goalUnitType: UnitType.custom,
            goalUnitId: 'custom_pushups',
            log: log,
          );

          expect(result, isNull);
        },
      );

      test('returns null when times log unit id differs from goal unit id', () {
        final log = HabitCompletionLogBuilder()
            .withLogValue(5)
            .withUnitId('unit_minute')
            .build();

        final result = HabitUnitConversionService.convertLogValueToGoalUnit(
          goalUnitType: UnitType.times,
          goalUnitId: 'unit_times',
          log: log,
        );

        expect(result, isNull);
      });

      test(
        'returns null when log unit ID is invalid for the goal unit type',
        () {
          // Arrange
          final log = HabitCompletionLogBuilder()
              .withLogValue(100)
              .withUnitId('unit_minute')
              .build();

          // Act
          final result = HabitUnitConversionService.convertLogValueToGoalUnit(
            goalUnitType: UnitType.weight,
            goalUnitId: 'unit_kg',
            log: log,
          );

          // Assert
          expect(result, isNull);
        },
      );
    });

    group('calculateTotalWithUnitConversion', () {
      test(
        'sums multiple logs with same unit type converting to goal unit',
        () {
          // Arrange
          final logs = [
            HabitCompletionLogBuilder()
                .withId('log-1')
                .withLogValue(500)
                .withUnitId('unit_gram')
                .build(),
            HabitCompletionLogBuilder()
                .withId('log-2')
                .withLogValue(1000)
                .withUnitId('unit_gram')
                .build(),
          ];

          // Act
          final result =
              HabitUnitConversionService.calculateTotalWithUnitConversion(
                goalUnitType: UnitType.weight,
                goalUnitId: 'unit_kg',
                logs: logs,
              );

          // Assert
          expect(result, 1.5);
        },
      );

      test('treats incompatible unit logs as zero and sums the rest', () {
        // Arrange
        final logs = [
          HabitCompletionLogBuilder()
              .withId('log-1')
              .withLogValue(500)
              .withUnitId('unit_gram')
              .build(),
          HabitCompletionLogBuilder()
              .withId('log-2')
              .withLogValue(60)
              .withUnitId('unit_minute')
              .build(),
        ];

        // Act
        final result =
            HabitUnitConversionService.calculateTotalWithUnitConversion(
              goalUnitType: UnitType.weight,
              goalUnitId: 'unit_kg',
              logs: logs,
            );

        // Assert
        expect(result, 0.5);
      });

      test('returns 0.0 for empty logs list', () {
        // Arrange
        final logs = <Never>[];

        // Act
        final result =
            HabitUnitConversionService.calculateTotalWithUnitConversion(
              goalUnitType: UnitType.weight,
              goalUnitId: 'unit_kg',
              logs: logs,
            );

        // Assert
        expect(result, 0.0);
      });
    });

    group('convertLogValueToGoalUnit - volume', () {
      test('converts volume from milliliters to liters', () {
        // Arrange
        final log = HabitCompletionLogBuilder()
            .withLogValue(1500)
            .withUnitId('unit_ml')
            .build();

        // Act
        final result = HabitUnitConversionService.convertLogValueToGoalUnit(
          goalUnitType: UnitType.volume,
          goalUnitId: 'unit_liter',
          log: log,
        );

        // Assert
        expect(result, 1.5);
      });

      test('converts volume from liters to milliliters', () {
        // Arrange
        final log = HabitCompletionLogBuilder()
            .withLogValue(2.5)
            .withUnitId('unit_liter')
            .build();

        // Act
        final result = HabitUnitConversionService.convertLogValueToGoalUnit(
          goalUnitType: UnitType.volume,
          goalUnitId: 'unit_ml',
          log: log,
        );

        // Assert
        expect(result, 2500.0);
      });
    });

    group('convertLogValueToGoalUnit - length', () {
      test('converts length from centimeters to meters', () {
        // Arrange
        final log = HabitCompletionLogBuilder()
            .withLogValue(250)
            .withUnitId('unit_cm')
            .build();

        // Act
        final result = HabitUnitConversionService.convertLogValueToGoalUnit(
          goalUnitType: UnitType.length,
          goalUnitId: 'unit_meter',
          log: log,
        );

        // Assert
        expect(result, 2.5);
      });

      test('converts length from kilometers to meters', () {
        // Arrange
        final log = HabitCompletionLogBuilder()
            .withLogValue(5)
            .withUnitId('unit_km')
            .build();

        // Act
        final result = HabitUnitConversionService.convertLogValueToGoalUnit(
          goalUnitType: UnitType.length,
          goalUnitId: 'unit_meter',
          log: log,
        );

        // Assert
        expect(result, 5000.0);
      });
    });
  });
}
