import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/extensions/string_extensions.dart';

void main() {
  group('toIntList', () {
    test('comma-separated integers', () {
      expect('1,2,3'.toIntList(), [1, 2, 3]);
    });

    test('with spaces around values', () {
      expect('1, 2, 3'.toIntList(), [1, 2, 3]);
    });

    test('custom delimiter', () {
      expect('1;2;3'.toIntList(delimiter: ';'), [1, 2, 3]);
    });

    test('invalid entries are skipped', () {
      expect('1,abc,3'.toIntList(), [1, 3]);
    });

    test('empty string returns empty list', () {
      expect(''.toIntList(), isEmpty);
    });

    test('single value', () {
      expect('42'.toIntList(), [42]);
    });

    test('negative numbers', () {
      expect('-1,2,-3'.toIntList(), [-1, 2, -3]);
    });
  });

  group('capitalize', () {
    test('lowercase word', () {
      expect('hello'.capitalize(), 'Hello');
    });

    test('already capitalized', () {
      expect('Hello'.capitalize(), 'Hello');
    });

    test('all uppercase becomes title case', () {
      expect('HELLO'.capitalize(), 'Hello');
    });

    test('single character', () {
      expect('a'.capitalize(), 'A');
    });
  });

  group('removeNewLines', () {
    test('replaces newline with space', () {
      expect('line1\nline2'.removeNewLines(), 'line1 line2');
    });

    test('replaces carriage return with space', () {
      expect('line1\rline2'.removeNewLines(), 'line1 line2');
    });

    test('replaces mixed line endings', () {
      expect('a\nb\rc'.removeNewLines(), 'a b c');
    });

    test('no newlines returns unchanged', () {
      expect('no newlines here'.removeNewLines(), 'no newlines here');
    });

    test('multiple consecutive newlines', () {
      expect('a\n\nb'.removeNewLines(), 'a  b');
    });
  });
}
