import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';

import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';

enum WeightUnit { mg, g, kg, ton }

enum TimeUnit { second, minute, hour, day }

enum LengthUnit { mm, cm, m, km }

enum VolumeUnit { ml, liter }

// TODO(dev): Add also imperial system

class UnitService {
  static double convertWeight({
    required double value,
    required WeightUnit from,
    required WeightUnit to,
  }) {
    if (from == to) {
      return value;
    }

    double valueInGrams;
    switch (from) {
      case WeightUnit.mg:
        valueInGrams = value / 1000;
      case WeightUnit.g:
        valueInGrams = value;
      case WeightUnit.kg:
        valueInGrams = value * 1000;
      case WeightUnit.ton:
        valueInGrams = value * 1e6;
    }

    switch (to) {
      case WeightUnit.mg:
        return valueInGrams * 1000;
      case WeightUnit.g:
        return valueInGrams;
      case WeightUnit.kg:
        return valueInGrams / 1000;
      case WeightUnit.ton:
        return valueInGrams / 1e6;
    }
  }

  static double convertTime({
    required double value,
    required TimeUnit from,
    required TimeUnit to,
  }) {
    if (from == to) {
      return value;
    }

    double valueInSeconds;
    switch (from) {
      case TimeUnit.second:
        valueInSeconds = value;
      case TimeUnit.minute:
        valueInSeconds = value * 60;
      case TimeUnit.hour:
        valueInSeconds = value * 3600;
      case TimeUnit.day:
        valueInSeconds = value * 86400;
    }

    switch (to) {
      case TimeUnit.second:
        return valueInSeconds;
      case TimeUnit.minute:
        return valueInSeconds / 60;
      case TimeUnit.hour:
        return valueInSeconds / 3600;
      case TimeUnit.day:
        return valueInSeconds / 86400;
    }
  }

  static double convertVolume({
    required double value,
    required VolumeUnit from,
    required VolumeUnit to,
  }) {
    if (from == to) {
      return value;
    }

    double valueInMilliliters;
    switch (from) {
      case VolumeUnit.ml:
        valueInMilliliters = value;
      case VolumeUnit.liter:
        valueInMilliliters = value * 1000;
    }

    switch (to) {
      case VolumeUnit.ml:
        return valueInMilliliters;
      case VolumeUnit.liter:
        return valueInMilliliters / 1000;
    }
  }

  static double convertLength({
    required double value,
    required LengthUnit from,
    required LengthUnit to,
  }) {
    if (from == to) {
      return value;
    }

    double valueInMeters;
    switch (from) {
      case LengthUnit.mm:
        valueInMeters = value / 1000;
      case LengthUnit.cm:
        valueInMeters = value / 100;
      case LengthUnit.m:
        valueInMeters = value;
      case LengthUnit.km:
        valueInMeters = value * 1000;
    }

    switch (to) {
      case LengthUnit.mm:
        return valueInMeters * 1000;
      case LengthUnit.cm:
        return valueInMeters * 100;
      case LengthUnit.m:
        return valueInMeters;
      case LengthUnit.km:
        return valueInMeters / 1000;
    }
  }

  static List<String> weightUnitIds = [
    DefaultDbData.unitGramId,
    DefaultDbData.unitKgId,
  ];
  static List<String> lengthUnitIds = [
    DefaultDbData.unitCmId,
    DefaultDbData.unitMeterId,
    DefaultDbData.unitKmId,
  ];
  static List<String> volumeUnitIds = [
    DefaultDbData.unitMlId,
    DefaultDbData.unitLiterId,
  ];
  static List<String> timeUnitIds = [
    DefaultDbData.unitSecondId,
    DefaultDbData.unitMinuteId,
    DefaultDbData.unitHourId,
  ];

  static UnitType getUnitTypeByUnitId(String unitId) {
    if (weightUnitIds.contains(unitId)) {
      return UnitType.weight;
    } else if (lengthUnitIds.contains(unitId)) {
      return UnitType.length;
    } else if (volumeUnitIds.contains(unitId)) {
      return UnitType.volume;
    } else if (timeUnitIds.contains(unitId)) {
      return UnitType.time;
    } else {
      return UnitType.custom;
    }
  }

  static WeightUnit? getWeightUnitById(String unitId) {
    if (unitId == DefaultDbData.unitGramId) {
      return WeightUnit.g;
    } else if (unitId == DefaultDbData.unitKgId) {
      return WeightUnit.kg;
    } else {
      return null;
    }
  }

  static TimeUnit? getTimeUnitById(String unitId) {
    if (unitId == DefaultDbData.unitSecondId) {
      return TimeUnit.second;
    } else if (unitId == DefaultDbData.unitMinuteId) {
      return TimeUnit.minute;
    } else if (unitId == DefaultDbData.unitHourId) {
      return TimeUnit.hour;
    } else {
      return null;
    }
  }

  static LengthUnit? getLengthUnitById(String unitId) {
    if (unitId == DefaultDbData.unitCmId) {
      return LengthUnit.cm;
    } else if (unitId == DefaultDbData.unitMeterId) {
      return LengthUnit.m;
    } else if (unitId == DefaultDbData.unitKmId) {
      return LengthUnit.km;
    } else {
      return null;
    }
  }

  static VolumeUnit? getVolumeUnitById(String unitId) {
    if (unitId == DefaultDbData.unitMlId) {
      return VolumeUnit.ml;
    } else if (unitId == DefaultDbData.unitLiterId) {
      return VolumeUnit.liter;
    } else {
      return null;
    }
  }
}
