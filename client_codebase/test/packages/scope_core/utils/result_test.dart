import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/utils/api_error_code.dart';
import 'package:scope_core/utils/result.dart';

void main() {
  group('Success', () {
    test('getValue returns the value', () {
      const Result<int> result = Success(42);
      expect(result.getValue(), 42);
    });

    test('getOrDefault returns the value', () {
      const Result<int> result = Success(42);
      expect(result.getOrDefault(0), 42);
    });

    test('getFailureMessage returns null', () {
      const Result<int> result = Success(42);
      expect(result.getFailureMessage(), isNull);
    });

    test('pattern matching extracts value', () {
      const Result<String> result = Success('hello');
      final extracted = switch (result) {
        Success(:final value) => value,
        Failure() => 'failed',
      };
      expect(extracted, 'hello');
    });
  });

  group('Failure', () {
    test('getValue returns null', () {
      const Result<int> result = Failure('error');
      expect(result.getValue(), isNull);
    });

    test('getOrDefault returns the default', () {
      const Result<int> result = Failure('error');
      expect(result.getOrDefault(99), 99);
    });

    test('getFailureMessage returns the message', () {
      const Result<int> result = Failure('something went wrong');
      expect(result.getFailureMessage(), 'something went wrong');
    });

    test('errorCode is accessible', () {
      const result = Failure<int>(
        'error',
        errorCode: ApiErrorCode.userNotFound,
      );
      expect(result.errorCode, ApiErrorCode.userNotFound);
    });

    test('errorCode defaults to null', () {
      const result = Failure<int>('error');
      expect(result.errorCode, isNull);
    });

    test('pattern matching extracts message', () {
      const Result<int> result = Failure('oops');
      final extracted = switch (result) {
        Success() => 'success',
        Failure(:final message) => message,
      };
      expect(extracted, 'oops');
    });
  });
}
