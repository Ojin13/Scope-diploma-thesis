import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/services/logger_service.dart';

void main() {
  group('LoggerService.scrubPii', () {
    group('emails', () {
      test('redacts a plain email', () {
        expect(
          LoggerService.scrubPii('Failed to register user@example.com'),
          'Failed to register [email]',
        );
      });

      test('redacts an email with plus addressing', () {
        expect(
          LoggerService.scrubPii('Notifying alice+test@scope.app'),
          'Notifying [email]',
        );
      });

      test('redacts an email with dots and dashes', () {
        expect(
          LoggerService.scrubPii('User first.last-name@sub.example.co.uk'),
          'User [email]',
        );
      });

      test('redacts multiple emails in one message', () {
        expect(
          LoggerService.scrubPii(
            'Failed to merge a@x.com into b@y.com',
          ),
          'Failed to merge [email] into [email]',
        );
      });
    });

    group('Bearer tokens', () {
      test('redacts a Bearer token', () {
        expect(
          LoggerService.scrubPii('Authorization: Bearer abc123.def-456_ghi'),
          'Authorization: Bearer [token]',
        );
      });

      test('redacts case-insensitively', () {
        expect(
          LoggerService.scrubPii('header bearer xyz789'),
          'header Bearer [token]',
        );
      });

      test('redacts a non-JWT token at end of line', () {
        expect(
          LoggerService.scrubPii('Token used: Bearer abc-def-ghi-123'),
          'Token used: Bearer [token]',
        );
      });

      test('JWT inside Bearer is redacted as JWT (more specific wins)', () {
        expect(
          LoggerService.scrubPii(
            'Token used: Bearer eyJhbGc.eyJzdWI.SflKxw',
          ),
          'Token used: Bearer [jwt]',
        );
      });
    });

    group('JWTs', () {
      test('redacts a JWT', () {
        expect(
          LoggerService.scrubPii(
            'Decoded token eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxMjMifQ.SflKxwRJ',
          ),
          'Decoded token [jwt]',
        );
      });

      test('redacts a JWT without signature', () {
        expect(
          LoggerService.scrubPii('Header eyJhbGc.eyJzdWI.'),
          'Header [jwt]',
        );
      });
    });

    group('Firebase API keys', () {
      test('redacts a Firebase web API key (39 chars total)', () {
        expect(
          LoggerService.scrubPii(
            'API call with AIzaSyDOCAbC123dEf456GhI789jKl012MnO345',
          ),
          'API call with [firebase_key]',
        );
      });
    });

    group('recovery codes', () {
      test('redacts a recovery code in standard format', () {
        expect(
          LoggerService.scrubPii('Restoring with code A1B2-C3D4-E5F6-G7H8'),
          'Restoring with code [recovery_code]',
        );
      });

      test('redacts an all-numeric recovery code', () {
        expect(
          LoggerService.scrubPii('Code 1234-5678-9012-3456 is valid'),
          'Code [recovery_code] is valid',
        );
      });

      test('does not match a partial code (only 3 groups)', () {
        const input = 'Partial ABCD-EFGH-IJKL is not a code';
        expect(LoggerService.scrubPii(input), input);
      });

      test('does not match lowercase blocks (codes are uppercase only)', () {
        const input = 'Lower abcd-efgh-ijkl-mnop is unrelated';
        expect(LoggerService.scrubPii(input), input);
      });
    });

    group('transfer PINs', () {
      test('redacts a PIN with equals sign', () {
        expect(
          LoggerService.scrubPii('Generated pin=123456 for transfer'),
          'Generated pin=[pin] for transfer',
        );
      });

      test('redacts a PIN with colon and space', () {
        expect(
          LoggerService.scrubPii('User entered pin: 987654'),
          'User entered pin=[pin]',
        );
      });

      test('redacts case-insensitively', () {
        expect(
          LoggerService.scrubPii('PIN=000111'),
          'pin=[pin]',
        );
      });

      test('does not match a 5-digit number after pin', () {
        const input = 'pin=12345 too short';
        expect(LoggerService.scrubPii(input), input);
      });
    });

    group('combined patterns', () {
      test('redacts multiple PII types in one message', () {
        expect(
          LoggerService.scrubPii(
            'Auth failed for user@scope.app with Bearer abc123 '
            'and recovery A1B2-C3D4-E5F6-G7H8',
          ),
          'Auth failed for [email] with Bearer [token] '
          'and recovery [recovery_code]',
        );
      });

      test('is idempotent (running twice produces same result)', () {
        const input = 'Auth failed for test@example.com';
        final once = LoggerService.scrubPii(input);
        final twice = LoggerService.scrubPii(once);
        expect(once, twice);
      });
    });

    group('benign strings (must not be touched)', () {
      test('passes through entity ids unchanged', () {
        const input = 'Failed to fetch habit by id habit-abc-123';
        expect(LoggerService.scrubPii(input), input);
      });

      test('passes through UUIDs unchanged', () {
        const input = 'Created soldier 550e8400-e29b-41d4-a716-446655440000';
        expect(LoggerService.scrubPii(input), input);
      });

      test('passes through ISO timestamps unchanged', () {
        const input = 'Last sync at 2026-04-11T10:30:00.000Z';
        expect(LoggerService.scrubPii(input), input);
      });

      test('passes through numeric counts unchanged', () {
        const input = 'Synced 12 habits, 3 goals, 47 tasks in 240ms';
        expect(LoggerService.scrubPii(input), input);
      });

      test('passes through error type names unchanged', () {
        const input = 'TypeError: Null check operator used on a null value';
        expect(LoggerService.scrubPii(input), input);
      });

      test('passes through file paths unchanged', () {
        const input =
            'Error in lib/features/habits/domain/usecases/create_habit.dart';
        expect(LoggerService.scrubPii(input), input);
      });

      test('passes through stack-trace-like strings unchanged', () {
        const input = '#0      _handler (package:scope/main.dart:42:7)';
        expect(LoggerService.scrubPii(input), input);
      });

      test('passes through empty string unchanged', () {
        expect(LoggerService.scrubPii(''), '');
      });
    });

    group('multi-line input', () {
      test('preserves newlines and scrubs across lines', () {
        const input = '''
Auth flow:
  - email: alice@example.com
  - token: Bearer xyz.123
  - recovery: A1B2-C3D4-E5F6-G7H8
''';
        const expected = '''
Auth flow:
  - email: [email]
  - token: Bearer [token]
  - recovery: [recovery_code]
''';
        expect(LoggerService.scrubPii(input), expected);
      });
    });
  });
}
