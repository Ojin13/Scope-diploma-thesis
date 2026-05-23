import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/utils/version_comparator.dart';

void main() {
  group('VersionComparator.isVersionBelow', () {
    test('returns true when current patch is below minimum', () {
      expect(VersionComparator.isVersionBelow('1.0.0', '1.0.1'), isTrue);
    });

    test('returns true when current minor is below minimum', () {
      expect(VersionComparator.isVersionBelow('1.0.0', '1.1.0'), isTrue);
    });

    test('returns true when current major is below minimum', () {
      expect(VersionComparator.isVersionBelow('1.9.9', '2.0.0'), isTrue);
    });

    test('returns false when versions are equal', () {
      expect(VersionComparator.isVersionBelow('1.0.0', '1.0.0'), isFalse);
    });

    test('returns false when current is above minimum', () {
      expect(VersionComparator.isVersionBelow('2.0.0', '1.9.9'), isFalse);
    });

    test('returns false when current patch is above minimum', () {
      expect(VersionComparator.isVersionBelow('1.0.2', '1.0.1'), isFalse);
    });

    test('handles missing segments by padding with 0', () {
      expect(VersionComparator.isVersionBelow('1.0', '1.0.1'), isTrue);
      expect(VersionComparator.isVersionBelow('1.0.1', '1.0'), isFalse);
      expect(VersionComparator.isVersionBelow('1', '1.0.0'), isFalse);
    });

    test('handles non-numeric segments as 0', () {
      expect(VersionComparator.isVersionBelow('1.0.abc', '1.0.1'), isTrue);
      expect(VersionComparator.isVersionBelow('1.0.1', '1.0.abc'), isFalse);
    });

    test('handles empty strings', () {
      expect(VersionComparator.isVersionBelow('', '1.0.0'), isTrue);
      expect(VersionComparator.isVersionBelow('1.0.0', ''), isFalse);
      expect(VersionComparator.isVersionBelow('', ''), isFalse);
    });

    test('handles large version numbers', () {
      expect(
        VersionComparator.isVersionBelow('99.99.99', '100.0.0'),
        isTrue,
      );
      expect(
        VersionComparator.isVersionBelow('100.0.0', '99.99.99'),
        isFalse,
      );
    });
  });
}
