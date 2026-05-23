import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/data/remote/dto/key_transfer/complete_key_transfer_response_dto.dart';
import 'package:scope_core/layers/domain/usecases/key_transfer/complete_key_transfer_usecase.dart';
import 'package:scope_core/services/analytics/analytics_constants.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late CompleteKeyTransferUseCase usecase;
  late MockEncryptionService mockEncryptionService;
  late MockRemoteDbDataSource mockRemoteDataSource;
  late MockSecureStorageRepository mockSecureStorage;
  late MockAnalyticsService mockAnalyticsService;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockEncryptionService = MockEncryptionService();
    mockRemoteDataSource = MockRemoteDbDataSource();
    mockSecureStorage = MockSecureStorageRepository();
    mockAnalyticsService = MockAnalyticsService();
    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    usecase = CompleteKeyTransferUseCase(
      mockEncryptionService,
      mockRemoteDataSource,
      mockSecureStorage,
      mockAnalyticsService,
    );
  });

  group('CompleteKeyTransferUseCase', () {
    final testPayload = KeyTransferPayloadBuilder()
        .withToken('token-123')
        .withSalt('test-salt')
        .withEncryptedKey('encrypted-key')
        .build();

    const testPin = '654321';
    const decryptedKey = 'decrypted-main-key-bytes';

    final testParams = CompleteKeyTransferParams(
      payload: testPayload,
      pin: testPin,
      method: EventKeyTransferMethod.qrCode,
    );

    void stubDecryptSuccess() {
      when(
        () => mockEncryptionService.decryptKeyFromPayload(
          payload: any(named: 'payload'),
          pin: any(named: 'pin'),
        ),
      ).thenAnswer((_) async => const Success(decryptedKey));
    }

    void stubRemoteCompleteSuccess() {
      when(
        () => mockRemoteDataSource.completeKeyTransfer(any()),
      ).thenAnswer(
        (_) async =>
            const Success(CompleteKeyTransferResponseDto(success: true)),
      );
    }

    void stubStorageSuccess() {
      when(
        () => mockSecureStorage.setEncryptionKey(any()),
      ).thenAnswer((_) async => const Success<bool>(true));
    }

    group('when all steps succeed', () {
      test('returns Success', () async {
        // Arrange
        stubDecryptSuccess();
        stubRemoteCompleteSuccess();
        stubStorageSuccess();

        // Act
        final result = await usecase(testParams);

        // Assert
        expect(result, isA<Success<void>>());
      });

      test(
        'calls decryptKeyFromPayload with correct payload and PIN',
        () async {
          // Arrange
          stubDecryptSuccess();
          stubRemoteCompleteSuccess();
          stubStorageSuccess();

          // Act
          await usecase(testParams);

          // Assert
          verify(
            () => mockEncryptionService.decryptKeyFromPayload(
              payload: testPayload,
              pin: testPin,
            ),
          ).called(1);
        },
      );

      test('calls completeKeyTransfer BEFORE storing key', () async {
        // Arrange
        stubDecryptSuccess();
        stubStorageSuccess();

        var apiCalledFirst = false;
        var storageCalledAfterApi = false;

        when(() => mockRemoteDataSource.completeKeyTransfer(any())).thenAnswer((
          _,
        ) {
          apiCalledFirst = true;
          return Future.value(
            const Success(CompleteKeyTransferResponseDto(success: true)),
          );
        });

        when(() => mockSecureStorage.setEncryptionKey(any())).thenAnswer((_) {
          if (apiCalledFirst) {
            storageCalledAfterApi = true;
          }
          return Future.value(const Success<bool>(true));
        });

        // Act
        await usecase(testParams);

        // Assert
        expect(apiCalledFirst, isTrue);
        expect(storageCalledAfterApi, isTrue);
        verify(
          () => mockRemoteDataSource.completeKeyTransfer('token-123'),
        ).called(1);
      });

      test('calls setEncryptionKey with decrypted key', () async {
        // Arrange
        stubDecryptSuccess();
        stubRemoteCompleteSuccess();
        stubStorageSuccess();

        // Act
        await usecase(testParams);

        // Assert
        verify(
          () => mockSecureStorage.setEncryptionKey(decryptedKey),
        ).called(1);
      });
    });

    group('when decryption fails', () {
      test('returns Failure with Incorrect PIN message', () async {
        // Arrange
        when(
          () => mockEncryptionService.decryptKeyFromPayload(
            payload: any(named: 'payload'),
            pin: any(named: 'pin'),
          ),
        ).thenAnswer((_) async => const Failure('Decryption error'));

        // Act
        final result = await usecase(testParams);

        // Assert
        expect(result, isA<Failure<void>>());
        expect((result as Failure).message, 'Incorrect PIN. Please try again.');
      });

      test('does not call remote data source', () async {
        // Arrange
        when(
          () => mockEncryptionService.decryptKeyFromPayload(
            payload: any(named: 'payload'),
            pin: any(named: 'pin'),
          ),
        ).thenAnswer((_) async => const Failure('Decryption error'));

        // Act
        await usecase(testParams);

        // Assert
        verifyNever(() => mockRemoteDataSource.completeKeyTransfer(any()));
      });

      test('does not store key', () async {
        // Arrange
        when(
          () => mockEncryptionService.decryptKeyFromPayload(
            payload: any(named: 'payload'),
            pin: any(named: 'pin'),
          ),
        ).thenAnswer((_) async => const Failure('Decryption error'));

        // Act
        await usecase(testParams);

        // Assert
        verifyNever(() => mockSecureStorage.setEncryptionKey(any()));
      });
    });

    group('when remote call fails', () {
      test('returns Failure', () async {
        // Arrange
        stubDecryptSuccess();
        when(
          () => mockRemoteDataSource.completeKeyTransfer(any()),
        ).thenAnswer((_) async => const Failure('Network error'));

        // Act
        final result = await usecase(testParams);

        // Assert
        expect(result, isA<Failure<void>>());
        expect(
          (result as Failure).message,
          'Transfer failed. Please try again.',
        );
      });

      test('does not store key locally', () async {
        // Arrange
        stubDecryptSuccess();
        when(
          () => mockRemoteDataSource.completeKeyTransfer(any()),
        ).thenAnswer((_) async => const Failure('Network error'));

        // Act
        await usecase(testParams);

        // Assert
        verifyNever(() => mockSecureStorage.setEncryptionKey(any()));
      });
    });

    group('error handling', () {
      test('catches unexpected exceptions and returns Failure', () async {
        // Arrange
        stubDecryptSuccess();
        stubRemoteCompleteSuccess();
        when(
          () => mockSecureStorage.setEncryptionKey(any()),
        ).thenThrow(Exception('Storage error'));

        // Act
        final result = await usecase(testParams);

        // Assert
        expect(result, isA<Failure<void>>());
        expect(
          (result as Failure).message,
          'Transfer failed. Please try again.',
        );
      });
    });
  });
}
