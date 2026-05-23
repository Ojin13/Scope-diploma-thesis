import 'dart:convert';

import 'package:crypto/crypto.dart' as crypto;
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/data/remote/interceptors/hmac_signing_interceptor.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockSecureStorageRepository mockSecureStorage;
  late HmacSigningInterceptor interceptor;

  final testKeyBytes = List.generate(32, (i) => i);
  final testKeyBase64 = base64Encode(testKeyBytes);

  final fixedTimestamp = DateTime.utc(2026, 2, 17, 12);

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(RequestOptions());
  });

  setUp(() {
    mockSecureStorage = MockSecureStorageRepository();
    interceptor = HmacSigningInterceptor(mockSecureStorage);

    MockableDate.setTestNow(fixedTimestamp);
  });

  tearDown(MockableDate.resetTestNow);

  String computeExpectedHmac({
    required String method,
    required String path,
    required int timestamp,
    required String body,
  }) {
    final payload = '$method\n$path\n$timestamp\n$body';
    final hmac = crypto.Hmac(crypto.sha256, testKeyBytes);
    return hmac.convert(utf8.encode(payload)).toString();
  }

  int expectedTimestamp() => fixedTimestamp.millisecondsSinceEpoch ~/ 1000;

  group('HmacSigningInterceptor', () {
    group('onRequest', () {
      test(
        'adds X-Timestamp and X-HMAC headers for POST with JSON body',
        () async {
          when(
            () => mockSecureStorage.getHmacKey(),
          ).thenAnswer((_) async => Success(testKeyBase64));

          final body = {'name': 'Test Task', 'description': 'A test'};
          final options = RequestOptions(
            path: '/api/v1/tasks',
            method: 'POST',
            data: body,
          );

          final handler = _MockRequestInterceptorHandler();
          when(() => handler.next(any())).thenReturn(null);

          await interceptor.onRequest(options, handler);

          expect(
            options.headers['X-Timestamp'],
            expectedTimestamp().toString(),
          );
          expect(
            options.headers['X-HMAC'],
            computeExpectedHmac(
              method: 'POST',
              path: '/api/v1/tasks',
              timestamp: expectedTimestamp(),
              body: jsonEncode(body),
            ),
          );
          verify(() => handler.next(options)).called(1);
        },
      );

      test(
        'uses empty string for body when data is null (GET request)',
        () async {
          when(
            () => mockSecureStorage.getHmacKey(),
          ).thenAnswer((_) async => Success(testKeyBase64));

          final options = RequestOptions(
            path: '/api/v1/tasks',
            method: 'GET',
          );

          final handler = _MockRequestInterceptorHandler();
          when(() => handler.next(any())).thenReturn(null);

          await interceptor.onRequest(options, handler);

          expect(
            options.headers['X-HMAC'],
            computeExpectedHmac(
              method: 'GET',
              path: '/api/v1/tasks',
              timestamp: expectedTimestamp(),
              body: '',
            ),
          );
        },
      );

      test('uses String body as-is for signature', () async {
        when(
          () => mockSecureStorage.getHmacKey(),
        ).thenAnswer((_) async => Success(testKeyBase64));

        const stringBody = '{"custom":"json"}';
        final options = RequestOptions(
          path: '/api/v1/sync',
          method: 'POST',
          data: stringBody,
        );

        final handler = _MockRequestInterceptorHandler();
        when(() => handler.next(any())).thenReturn(null);

        await interceptor.onRequest(options, handler);

        expect(
          options.headers['X-HMAC'],
          computeExpectedHmac(
            method: 'POST',
            path: '/api/v1/sync',
            timestamp: expectedTimestamp(),
            body: stringBody,
          ),
        );
      });

      test('includes query parameters in signed path', () async {
        when(
          () => mockSecureStorage.getHmacKey(),
        ).thenAnswer((_) async => Success(testKeyBase64));

        final options = RequestOptions(
          path: '/api/v1/users/search',
          method: 'GET',
          queryParameters: {'query': 'test'},
        );

        final handler = _MockRequestInterceptorHandler();
        when(() => handler.next(any())).thenReturn(null);

        await interceptor.onRequest(options, handler);

        expect(
          options.headers['X-HMAC'],
          computeExpectedHmac(
            method: 'GET',
            path: '/api/v1/users/search?query=test',
            timestamp: expectedTimestamp(),
            body: '',
          ),
        );
      });

      test('uses empty string body for FormData', () async {
        when(
          () => mockSecureStorage.getHmacKey(),
        ).thenAnswer((_) async => Success(testKeyBase64));

        final options = RequestOptions(
          path: '/api/v1/upload',
          method: 'POST',
          data: FormData.fromMap({'file': 'data'}),
        );

        final handler = _MockRequestInterceptorHandler();
        when(() => handler.next(any())).thenReturn(null);

        await interceptor.onRequest(options, handler);

        expect(
          options.headers['X-HMAC'],
          computeExpectedHmac(
            method: 'POST',
            path: '/api/v1/upload',
            timestamp: expectedTimestamp(),
            body: '',
          ),
        );
      });

      test('continues without headers when HMAC key is unavailable', () async {
        when(
          () => mockSecureStorage.getHmacKey(),
        ).thenAnswer((_) async => const Failure('Key not found'));

        final options = RequestOptions(
          path: '/api/v1/tasks',
          method: 'GET',
        );

        final handler = _MockRequestInterceptorHandler();
        when(() => handler.next(any())).thenReturn(null);

        await interceptor.onRequest(options, handler);

        expect(options.headers.containsKey('X-HMAC'), isFalse);
        expect(options.headers.containsKey('X-Timestamp'), isFalse);
        verify(() => handler.next(options)).called(1);
      });

      test('continues without headers when exception occurs', () async {
        when(
          () => mockSecureStorage.getHmacKey(),
        ).thenThrow(Exception('Storage error'));

        final options = RequestOptions(
          path: '/api/v1/tasks',
          method: 'GET',
        );

        final handler = _MockRequestInterceptorHandler();
        when(() => handler.next(any())).thenReturn(null);

        await interceptor.onRequest(options, handler);

        expect(options.headers.containsKey('X-HMAC'), isFalse);
        expect(options.headers.containsKey('X-Timestamp'), isFalse);
        verify(() => handler.next(options)).called(1);
      });
    });

    group('signature correctness', () {
      test('different methods produce different signatures', () async {
        when(
          () => mockSecureStorage.getHmacKey(),
        ).thenAnswer((_) async => Success(testKeyBase64));

        final getOptions = RequestOptions(
          path: '/api/v1/tasks',
          method: 'GET',
        );
        final deleteOptions = RequestOptions(
          path: '/api/v1/tasks',
          method: 'DELETE',
        );

        final handler = _MockRequestInterceptorHandler();
        when(() => handler.next(any())).thenReturn(null);

        await interceptor.onRequest(getOptions, handler);
        await interceptor.onRequest(deleteOptions, handler);

        expect(
          getOptions.headers['X-HMAC'],
          isNot(equals(deleteOptions.headers['X-HMAC'])),
        );
      });

      test('different paths produce different signatures', () async {
        when(
          () => mockSecureStorage.getHmacKey(),
        ).thenAnswer((_) async => Success(testKeyBase64));

        final options1 = RequestOptions(
          path: '/api/v1/tasks',
          method: 'GET',
        );
        final options2 = RequestOptions(
          path: '/api/v1/habits',
          method: 'GET',
        );

        final handler = _MockRequestInterceptorHandler();
        when(() => handler.next(any())).thenReturn(null);

        await interceptor.onRequest(options1, handler);
        await interceptor.onRequest(options2, handler);

        expect(
          options1.headers['X-HMAC'],
          isNot(equals(options2.headers['X-HMAC'])),
        );
      });

      test('different bodies produce different signatures', () async {
        when(
          () => mockSecureStorage.getHmacKey(),
        ).thenAnswer((_) async => Success(testKeyBase64));

        final options1 = RequestOptions(
          path: '/api/v1/tasks',
          method: 'POST',
          data: {'name': 'Task A'},
        );
        final options2 = RequestOptions(
          path: '/api/v1/tasks',
          method: 'POST',
          data: {'name': 'Task B'},
        );

        final handler = _MockRequestInterceptorHandler();
        when(() => handler.next(any())).thenReturn(null);

        await interceptor.onRequest(options1, handler);
        await interceptor.onRequest(options2, handler);

        expect(
          options1.headers['X-HMAC'],
          isNot(equals(options2.headers['X-HMAC'])),
        );
      });

      test('different timestamps produce different signatures', () async {
        when(
          () => mockSecureStorage.getHmacKey(),
        ).thenAnswer((_) async => Success(testKeyBase64));

        final handler = _MockRequestInterceptorHandler();
        when(() => handler.next(any())).thenReturn(null);

        final options1 = RequestOptions(
          path: '/api/v1/tasks',
          method: 'GET',
        );
        MockableDate.setTestNow(DateTime.utc(2026, 2, 17, 12));
        await interceptor.onRequest(options1, handler);

        final options2 = RequestOptions(
          path: '/api/v1/tasks',
          method: 'GET',
        );
        MockableDate.setTestNow(DateTime.utc(2026, 2, 17, 13));
        await interceptor.onRequest(options2, handler);

        expect(
          options1.headers['X-HMAC'],
          isNot(equals(options2.headers['X-HMAC'])),
        );
      });
    });
  });
}

class _MockRequestInterceptorHandler extends Mock
    implements RequestInterceptorHandler {}
