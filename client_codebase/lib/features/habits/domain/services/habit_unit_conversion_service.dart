import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/domain/services/unit_converter_service.dart';

class HabitUnitConversionService {
  // returns null when the log's unit cannot convert to the goal unit
  static double? convertLogValueToGoalUnit({
    required UnitType goalUnitType,
    required String goalUnitId,
    required HabitCompletionLog log,
  }) {
    switch (goalUnitType) {
      case UnitType.weight:
        final goalUnit = UnitService.getWeightUnitById(goalUnitId);
        final logUnit = UnitService.getWeightUnitById(log.unitId);
        if (goalUnit == null || logUnit == null) return null;
        return UnitService.convertWeight(
          value: log.logValue,
          from: logUnit,
          to: goalUnit,
        );

      case UnitType.time:
        final goalUnit = UnitService.getTimeUnitById(goalUnitId);
        final logUnit = UnitService.getTimeUnitById(log.unitId);
        if (goalUnit == null || logUnit == null) return null;
        return UnitService.convertTime(
          value: log.logValue,
          from: logUnit,
          to: goalUnit,
        );

      case UnitType.length:
        final goalUnit = UnitService.getLengthUnitById(goalUnitId);
        final logUnit = UnitService.getLengthUnitById(log.unitId);
        if (goalUnit == null || logUnit == null) return null;
        return UnitService.convertLength(
          value: log.logValue,
          from: logUnit,
          to: goalUnit,
        );

      case UnitType.volume:
        final goalUnit = UnitService.getVolumeUnitById(goalUnitId);
        final logUnit = UnitService.getVolumeUnitById(log.unitId);
        if (goalUnit == null || logUnit == null) return null;
        return UnitService.convertVolume(
          value: log.logValue,
          from: logUnit,
          to: goalUnit,
        );

      case UnitType.custom:
        // custom units only match when the log used the exact same unit id.
        if (log.unitId != goalUnitId) return null;
        return log.logValue;

      case UnitType.times:
        if (log.unitId != goalUnitId) return null;
        return log.logValue;
    }
  }

  static double calculateTotalWithUnitConversion({
    required UnitType goalUnitType,
    required String goalUnitId,
    required List<HabitCompletionLog> logs,
  }) {
    return logs.fold<double>(0, (sum, log) {
      final convertedValue = convertLogValueToGoalUnit(
        goalUnitType: goalUnitType,
        goalUnitId: goalUnitId,
        log: log,
      );
      return sum + (convertedValue ?? 0);
    });
  }
}
