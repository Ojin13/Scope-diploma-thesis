import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_qr_data.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/layers/domain/usecases/key_transfer/generate_key_transfer_qr_usecase.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GenerateKeyTransferQrUseCase usecase;
  late MockEncryptionService mockEncryptionService;
  late MockRemoteDbDataSource mockRemoteDataSource;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockEncryptionService = MockEncryptionService();
    mockRemoteDataSource = MockRemoteDbDataSource();
    usecase = GenerateKeyTransferQrUseCase(
      mockEncryptionService,
      mockRemoteDataSource,
    );
  });

  group('GenerateKeyTransferQrUseCase', () {
    final testServerResponse = CreateKeyTransferResponseDtoBuilder()
        .withToken('server-token-123')
        .withExpiresAt(DateTime(2025, 12, 31))
        .build();

    const testPin = '654321';

    final testPayload = KeyTransferPayloadBuilder()
        .withToken('server-token-123')
        .withSalt('generated-salt')
        .withEncryptedKey('encrypted-main-key')
        .build();

    void stubRemoteSuccess() {
      when(
        () => mockRemoteDataSource.createKeyTransfer(),
      ).thenAnswer((_) async => Success(testServerResponse));
    }

    void stubPinGeneration() {
      when(
        () => mockEncryptionService.generateTransferPin(),
      ).thenReturn(testPin);
    }

    void stubPayloadCreation() {
      when(
        () => mockEncryptionService.createTransferPayload(
          token: any<String>(named: 'token'),
          pin: any<String>(named: 'pin'),
        ),
      ).thenAnswer((_) async => testPayload);
    }

    group('when all dependencies succeed', () {
      test('returns Success with KeyTransferQrData', () async {
        // Arrange
        stubRemoteSuccess();
        stubPinGeneration();
        stubPayloadCreation();

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Success<KeyTransferQrData>>());
        final qrData = (result as Success<KeyTransferQrData>).value;
        expect(qrData.pin, testPin);
        expect(qrData.expiresAt, DateTime(2025, 12, 31));
      });

      test('calls createKeyTransfer on RemoteDbDataSource', () async {
        // Arrange
        stubRemoteSuccess();
        stubPinGeneration();
        stubPayloadCreation();

        // Act
        await usecase(NoParams());

        // Assert
        verify(() => mockRemoteDataSource.createKeyTransfer()).called(1);
      });

      test('calls generateTransferPin on EncryptionService', () async {
        // Arrange
        stubRemoteSuccess();
        stubPinGeneration();
        stubPayloadCreation();

        // Act
        await usecase(NoParams());

        // Assert
        verify(() => mockEncryptionService.generateTransferPin()).called(1);
      });

      test('calls createTransferPayload with correct token and pin', () async {
        // Arrange
        stubRemoteSuccess();
        stubPinGeneration();
        stubPayloadCreation();

        // Act
        await usecase(NoParams());

        // Assert
        verify(
          () => mockEncryptionService.createTransferPayload(
            token: 'server-token-123',
            pin: testPin,
          ),
        ).called(1);
      });

      test('QR content contains encoded payload JSON', () async {
        // Arrange
        stubRemoteSuccess();
        stubPinGeneration();
        stubPayloadCreation();

        // Act
        final result = await usecase(NoParams());

        // Assert
        final qrData = (result as Success<KeyTransferQrData>).value;
        final decodedContent =
            jsonDecode(qrData.qrContent) as Map<String, dynamic>;
        expect(decodedContent, isA<Map<String, dynamic>>());
        expect(decodedContent['t'], testPayload.token);
      });
    });

    group('when remote call fails', () {
      test('returns Failure', () async {
        // Arrange
        when(
          () => mockRemoteDataSource.createKeyTransfer(),
        ).thenAnswer((_) async => const Failure('Network error'));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Failure<KeyTransferQrData>>());
      });

      test('does not call generateTransferPin', () async {
        // Arrange
        when(
          () => mockRemoteDataSource.createKeyTransfer(),
        ).thenAnswer((_) async => const Failure('Network error'));

        // Act
        await usecase(NoParams());

        // Assert
        verifyNever(() => mockEncryptionService.generateTransferPin());
      });
    });

    group('when createTransferPayload throws', () {
      test('returns Failure', () async {
        // Arrange
        stubRemoteSuccess();
        stubPinGeneration();
        when(
          () => mockEncryptionService.createTransferPayload(
            token: any<String>(named: 'token'),
            pin: any<String>(named: 'pin'),
          ),
        ).thenThrow(Exception('Encryption failed'));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Failure<KeyTransferQrData>>());
      });
    });

    group('error handling', () {
      test('catches unexpected exceptions and returns Failure', () async {
        // Arrange
        stubRemoteSuccess();
        when(
          () => mockEncryptionService.generateTransferPin(),
        ).thenThrow(Exception('Unexpected error'));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Failure<KeyTransferQrData>>());
        expect(
          (result as Failure<KeyTransferQrData>).message,
          'Failed to generate key transfer QR',
        );
      });
    });
  });
}
