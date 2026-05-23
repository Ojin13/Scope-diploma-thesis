import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_payload.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_reason.dart';
import 'package:scope_core/layers/domain/usecases/key_transfer/validate_transfer_token_usecase.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late ValidateTransferTokenUseCase usecase;
  late MockRemoteDbDataSource mockRemoteDataSource;
  late MockEncryptionService mockEncryptionService;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockRemoteDataSource = MockRemoteDbDataSource();
    mockEncryptionService = MockEncryptionService();
    usecase = ValidateTransferTokenUseCase(
      mockRemoteDataSource,
      mockEncryptionService,
    );
  });

  group('ValidateTransferTokenUseCase', () {
    const testQrContent = '{"v":1,"t":"token-123","s":"salt","k":"key"}';

    final testPayload = KeyTransferPayloadBuilder()
        .withToken('token-123')
        .withSalt('salt')
        .withEncryptedKey('key')
        .build();

    final validResponse = ValidateKeyTransferResponseDtoBuilder()
        .withValid(valid: true)
        .withExpiresAt(DateTime(2025, 12, 31))
        .build();

    void stubParseQrSuccess() {
      when(
        () => mockEncryptionService.parseQrContent(any()),
      ).thenReturn(testPayload);
    }

    void stubValidateTokenSuccess() {
      when(
        () => mockRemoteDataSource.validateKeyTransferToken(any()),
      ).thenAnswer((_) async => Success(validResponse));
    }

    group('when QR content is valid and token is valid', () {
      test('returns Success with KeyTransferPayload', () async {
        // Arrange
        stubParseQrSuccess();
        stubValidateTokenSuccess();

        // Act
        final result = await usecase(testQrContent);

        // Assert
        expect(result, isA<Success<KeyTransferPayload>>());
        final payload = (result as Success<KeyTransferPayload>).value;
        expect(payload.token, 'token-123');
      });

      test('calls parseQrContent with QR string', () async {
        // Arrange
        stubParseQrSuccess();
        stubValidateTokenSuccess();

        // Act
        await usecase(testQrContent);

        // Assert
        verify(
          () => mockEncryptionService.parseQrContent(testQrContent),
        ).called(1);
      });

      test('calls validateKeyTransferToken with correct token', () async {
        // Arrange
        stubParseQrSuccess();
        stubValidateTokenSuccess();

        // Act
        await usecase(testQrContent);

        // Assert
        verify(
          () => mockRemoteDataSource.validateKeyTransferToken('token-123'),
        ).called(1);
      });
    });

    group('when QR content parsing fails', () {
      test('returns Failure with Invalid QR code format message', () async {
        // Arrange
        when(
          () => mockEncryptionService.parseQrContent(any()),
        ).thenReturn(null);

        // Act
        final result = await usecase(testQrContent);

        // Assert
        expect(result, isA<Failure<KeyTransferPayload>>());
        expect((result as Failure).message, 'Invalid QR code format');
      });

      test('does not call remote data source', () async {
        // Arrange
        when(
          () => mockEncryptionService.parseQrContent(any()),
        ).thenReturn(null);

        // Act
        await usecase(testQrContent);

        // Assert
        verifyNever(() => mockRemoteDataSource.validateKeyTransferToken(any()));
      });
    });

    group('when token validation fails', () {
      test('reason: expired - returns This QR code has expired', () async {
        // Arrange
        stubParseQrSuccess();
        when(
          () => mockRemoteDataSource.validateKeyTransferToken(any()),
        ).thenAnswer(
          (_) async => Success(
            ValidateKeyTransferResponseDtoBuilder()
                .withValid(valid: false)
                .withReason(KeyTransferReason.expired)
                .build(),
          ),
        );

        // Act
        final result = await usecase(testQrContent);

        // Assert
        expect(result, isA<Failure<KeyTransferPayload>>());
        expect((result as Failure).message, 'This QR code has expired');
      });

      test(
        'reason: used - returns This QR code has already been used',
        () async {
          // Arrange
          stubParseQrSuccess();
          when(
            () => mockRemoteDataSource.validateKeyTransferToken(any()),
          ).thenAnswer(
            (_) async => Success(
              ValidateKeyTransferResponseDtoBuilder()
                  .withValid(valid: false)
                  .withReason(KeyTransferReason.used)
                  .build(),
            ),
          );

          // Act
          final result = await usecase(testQrContent);

          // Assert
          expect(result, isA<Failure<KeyTransferPayload>>());
          expect(
            (result as Failure).message,
            'This QR code has already been used',
          );
        },
      );

      test('reason: unknown - returns Invalid QR code', () async {
        // Arrange
        stubParseQrSuccess();
        when(
          () => mockRemoteDataSource.validateKeyTransferToken(any()),
        ).thenAnswer(
          (_) async => Success(
            ValidateKeyTransferResponseDtoBuilder()
                .withValid(valid: false)
                .withReason(KeyTransferReason.notFound)
                .build(),
          ),
        );

        // Act
        final result = await usecase(testQrContent);

        // Assert
        expect(result, isA<Failure<KeyTransferPayload>>());
        expect((result as Failure).message, 'Invalid QR code');
      });
    });

    group('when remote call fails', () {
      test('returns Failure', () async {
        // Arrange
        stubParseQrSuccess();
        when(
          () => mockRemoteDataSource.validateKeyTransferToken(any()),
        ).thenAnswer((_) async => const Failure('Network error'));

        // Act
        final result = await usecase(testQrContent);

        // Assert
        expect(result, isA<Failure<KeyTransferPayload>>());
        expect(
          (result as Failure).message,
          'Failed to validate QR code. Please try again.',
        );
      });
    });

    group('error handling', () {
      test('catches unexpected exceptions and returns Failure', () async {
        // Arrange
        stubParseQrSuccess();
        when(
          () => mockRemoteDataSource.validateKeyTransferToken(any()),
        ).thenThrow(Exception('Network error'));

        // Act
        final result = await usecase(testQrContent);

        // Assert
        expect(result, isA<Failure<KeyTransferPayload>>());
        expect(
          (result as Failure).message,
          'Failed to validate QR code. Please try again.',
        );
      });
    });
  });
}
