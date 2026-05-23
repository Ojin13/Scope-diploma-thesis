import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/domain/services/unit_converter_service.dart';

void main() {
  group('UnitService', () {
    group('convertWeight', () {
      test('same unit returns unchanged value', () {
        expect(
          UnitService.convertWeight(
            value: 42,
            from: WeightUnit.kg,
            to: WeightUnit.kg,
          ),
          42,
        );
      });

      test('grams to kilograms', () {
        expect(
          UnitService.convertWeight(
            value: 1500,
            from: WeightUnit.g,
            to: WeightUnit.kg,
          ),
          1.5,
        );
      });

      test('kilograms to grams', () {
        expect(
          UnitService.convertWeight(
            value: 2.5,
            from: WeightUnit.kg,
            to: WeightUnit.g,
          ),
          2500,
        );
      });

      test('milligrams to kilograms', () {
        expect(
          UnitService.convertWeight(
            value: 1000000,
            from: WeightUnit.mg,
            to: WeightUnit.kg,
          ),
          1.0,
        );
      });

      test('tons to grams', () {
        expect(
          UnitService.convertWeight(
            value: 1,
            from: WeightUnit.ton,
            to: WeightUnit.g,
          ),
          1e6,
        );
      });
    });

    group('convertTime', () {
      test('same unit returns unchanged value', () {
        expect(
          UnitService.convertTime(
            value: 30,
            from: TimeUnit.minute,
            to: TimeUnit.minute,
          ),
          30,
        );
      });

      test('minutes to hours', () {
        expect(
          UnitService.convertTime(
            value: 90,
            from: TimeUnit.minute,
            to: TimeUnit.hour,
          ),
          1.5,
        );
      });

      test('hours to seconds', () {
        expect(
          UnitService.convertTime(
            value: 2,
            from: TimeUnit.hour,
            to: TimeUnit.second,
          ),
          7200,
        );
      });

      test('days to hours', () {
        expect(
          UnitService.convertTime(
            value: 1,
            from: TimeUnit.day,
            to: TimeUnit.hour,
          ),
          24,
        );
      });
    });

    group('convertVolume', () {
      test('same unit returns unchanged value', () {
        expect(
          UnitService.convertVolume(
            value: 500,
            from: VolumeUnit.ml,
            to: VolumeUnit.ml,
          ),
          500,
        );
      });

      test('milliliters to liters', () {
        expect(
          UnitService.convertVolume(
            value: 2500,
            from: VolumeUnit.ml,
            to: VolumeUnit.liter,
          ),
          2.5,
        );
      });

      test('liters to milliliters', () {
        expect(
          UnitService.convertVolume(
            value: 3.5,
            from: VolumeUnit.liter,
            to: VolumeUnit.ml,
          ),
          3500,
        );
      });
    });

    group('convertLength', () {
      test('same unit returns unchanged value', () {
        expect(
          UnitService.convertLength(
            value: 100,
            from: LengthUnit.m,
            to: LengthUnit.m,
          ),
          100,
        );
      });

      test('centimeters to meters', () {
        expect(
          UnitService.convertLength(
            value: 150,
            from: LengthUnit.cm,
            to: LengthUnit.m,
          ),
          1.5,
        );
      });

      test('kilometers to meters', () {
        expect(
          UnitService.convertLength(
            value: 5,
            from: LengthUnit.km,
            to: LengthUnit.m,
          ),
          5000,
        );
      });

      test('millimeters to kilometers', () {
        expect(
          UnitService.convertLength(
            value: 1000000,
            from: LengthUnit.mm,
            to: LengthUnit.km,
          ),
          1.0,
        );
      });
    });

    group('getUnitTypeByUnitId', () {
      test('returns weight for gram unit id', () {
        expect(
          UnitService.getUnitTypeByUnitId(DefaultDbData.unitGramId),
          UnitType.weight,
        );
      });

      test('returns time for minute unit id', () {
        expect(
          UnitService.getUnitTypeByUnitId(DefaultDbData.unitMinuteId),
          UnitType.time,
        );
      });

      test('returns volume for liter unit id', () {
        expect(
          UnitService.getUnitTypeByUnitId(DefaultDbData.unitLiterId),
          UnitType.volume,
        );
      });

      test('returns length for km unit id', () {
        expect(
          UnitService.getUnitTypeByUnitId(DefaultDbData.unitKmId),
          UnitType.length,
        );
      });

      test('returns custom for unknown unit id', () {
        expect(
          UnitService.getUnitTypeByUnitId('some_custom_unit'),
          UnitType.custom,
        );
      });
    });

    group('unit lookup by id', () {
      test('getWeightUnitById returns correct unit', () {
        expect(
          UnitService.getWeightUnitById(DefaultDbData.unitKgId),
          WeightUnit.kg,
        );
        expect(
          UnitService.getWeightUnitById(DefaultDbData.unitGramId),
          WeightUnit.g,
        );
      });

      test('getWeightUnitById returns null for unknown id', () {
        expect(UnitService.getWeightUnitById('unknown'), isNull);
      });

      test('getTimeUnitById returns correct units', () {
        expect(
          UnitService.getTimeUnitById(DefaultDbData.unitHourId),
          TimeUnit.hour,
        );
        expect(
          UnitService.getTimeUnitById(DefaultDbData.unitMinuteId),
          TimeUnit.minute,
        );
        expect(
          UnitService.getTimeUnitById(DefaultDbData.unitSecondId),
          TimeUnit.second,
        );
      });

      test('getTimeUnitById returns null for unknown id', () {
        expect(UnitService.getTimeUnitById('unknown'), isNull);
      });

      test('getLengthUnitById returns correct units', () {
        expect(
          UnitService.getLengthUnitById(DefaultDbData.unitCmId),
          LengthUnit.cm,
        );
        expect(
          UnitService.getLengthUnitById(DefaultDbData.unitMeterId),
          LengthUnit.m,
        );
        expect(
          UnitService.getLengthUnitById(DefaultDbData.unitKmId),
          LengthUnit.km,
        );
      });

      test('getVolumeUnitById returns correct units', () {
        expect(
          UnitService.getVolumeUnitById(DefaultDbData.unitMlId),
          VolumeUnit.ml,
        );
        expect(
          UnitService.getVolumeUnitById(DefaultDbData.unitLiterId),
          VolumeUnit.liter,
        );
      });

      test('getVolumeUnitById returns null for unknown id', () {
        expect(UnitService.getVolumeUnitById('unknown'), isNull);
      });
    });
  });
}
