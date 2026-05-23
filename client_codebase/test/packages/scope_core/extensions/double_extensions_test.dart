import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/extensions/double_extensions.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';

void main() {
  group('toDisplayString', () {
    test('whole number shows as integer', () {
      expect(1.0.toDisplayString(), '1');
    });

    test('large whole number shows as integer', () {
      expect(15.0.toDisplayString(), '15');
    });

    test('one decimal place preserved', () {
      expect(1.1.toDisplayString(), '1.1');
    });

    test('two decimal places preserved', () {
      expect(1.35.toDisplayString(), '1.35');
    });

    test('trailing zero removed', () {
      expect(1.30.toDisplayString(), '1.3');
    });

    test('zero shows as integer', () {
      expect(0.0.toDisplayString(), '0');
    });

    test('negative decimal', () {
      expect((-3.5).toDisplayString(), '-3.5');
    });

    test('negative whole number', () {
      expect((-10.0).toDisplayString(), '-10');
    });
  });

  group('toDisplayStringWithUnit', () {
    test('with showUnit true and non-times unit shows unit name', () {
      expect(
        1.5.toDisplayStringWithUnit('kg', showUnit: true, unitId: 'some_unit'),
        '1.5 kg',
      );
    });

    test('with showUnit false hides unit', () {
      expect(
        10.0.toDisplayStringWithUnit(
          'kg',
          showUnit: false,
          unitId: 'some_unit',
        ),
        '10',
      );
    });

    test('times unit with value > 1 shows plural completions', () {
      expect(
        3.0.toDisplayStringWithUnit(
          'times',
          showUnit: true,
          unitId: DefaultDbData.unitTimesId,
        ),
        '3 completions',
      );
    });

    test('times unit with value == 1 shows singular completion', () {
      expect(
        1.0.toDisplayStringWithUnit(
          'times',
          showUnit: true,
          unitId: DefaultDbData.unitTimesId,
        ),
        '1 completion',
      );
    });

    test('times unit with value < 1 shows singular completion', () {
      expect(
        0.5.toDisplayStringWithUnit(
          'times',
          showUnit: true,
          unitId: DefaultDbData.unitTimesId,
        ),
        '0.5 completion',
      );
    });
  });
}
