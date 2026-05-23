import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/data/remote/dto/users/encrypted_encryption_key/encrypted_encryption_key_response_dto.dart';
import 'package:scope_core/layers/domain/usecases/encryption/restore_key_from_recovery_code_usecase.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockRemoteDbDataSource mockRemoteDataSource;
  late MockEncryptionService mockEncryptionService;
  late MockSecureStorageRepository mockSecureStorageRepository;
  late RestoreKeyFromRecoveryCodeUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockRemoteDataSource = MockRemoteDbDataSource();
    mockEncryptionService = MockEncryptionService();
    mockSecureStorageRepository = MockSecureStorageRepository();
    useCase = RestoreKeyFromRecoveryCodeUseCase(
      mockRemoteDataSource,
      mockEncryptionService,
      mockSecureStorageRepository,
    );
  });

  const testRecoveryCode = 'ABCD-EFGH-IJKL-MNOP';
  const testEncryptedKeyFromServer = 'salt.encryptedKeyBase64';
  const testDecryptedKey = 'decrypted-encryption-key';
  const testNewRecoveryCode = 'WXYZ-1234-5678-90AB';
  const testNewEncryptedKey = 'newSalt.newEncryptedKeyBase64';

  const testResponseDto = EncryptedEncryptionKeyResponseDto(
    encryptedEncryptionKey: testEncryptedKeyFromServer,
  );

  group('RestoreKeyFromRecoveryCodeUseCase', () {
    test(
      'returns Success with new recovery code when all steps succeed',
      () async {
        // Arrange
        when(
          () => mockRemoteDataSource.getEncryptedEncryptionKey(),
        ).thenAnswer((_) async => const Success(testResponseDto));

        when(
          () => mockEncryptionService.decryptEncryptionKeyWithRecoveryCode(
            testEncryptedKeyFromServer,
            testRecoveryCode,
          ),
        ).thenAnswer((_) async => testDecryptedKey);

        when(
          () => mockSecureStorageRepository.setEncryptionKey(testDecryptedKey),
        ).thenAnswer((_) async => const Success<bool>(true));

        when(
          () => mockEncryptionService.generateRecoveryCode(),
        ).thenReturn(testNewRecoveryCode);

        when(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            testNewRecoveryCode,
            testDecryptedKey,
          ),
        ).thenAnswer((_) async => testNewEncryptedKey);

        when(
          () => mockRemoteDataSource.updateEncryptedEncryptionKey(
            testNewEncryptedKey,
          ),
        ).thenAnswer((_) async => const Success<bool>(true));

        // Act
        final result = await useCase.call(testRecoveryCode);

        // Assert
        expect(result, isA<Success<String>>());
        expect((result as Success).value, testNewRecoveryCode);

        verify(
          () => mockRemoteDataSource.getEncryptedEncryptionKey(),
        ).called(1);
        verify(
          () => mockEncryptionService.decryptEncryptionKeyWithRecoveryCode(
            testEncryptedKeyFromServer,
            testRecoveryCode,
          ),
        ).called(1);
        verify(
          () => mockSecureStorageRepository.setEncryptionKey(testDecryptedKey),
        ).called(1);
        verify(() => mockEncryptionService.generateRecoveryCode()).called(1);
        verify(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            testNewRecoveryCode,
            testDecryptedKey,
          ),
        ).called(1);
        verify(
          () => mockRemoteDataSource.updateEncryptedEncryptionKey(
            testNewEncryptedKey,
          ),
        ).called(1);
      },
    );

    test(
      'returns Failure when fetching encrypted key from server fails',
      () async {
        // Arrange
        when(
          () => mockRemoteDataSource.getEncryptedEncryptionKey(),
        ).thenAnswer((_) async => const Failure('Network error'));

        // Act
        final result = await useCase.call(testRecoveryCode);

        // Assert
        expect(result, isA<Failure<String>>());
        expect((result as Failure).message, 'Network error');

        verify(
          () => mockRemoteDataSource.getEncryptedEncryptionKey(),
        ).called(1);
        verifyNever(
          () => mockEncryptionService.decryptEncryptionKeyWithRecoveryCode(
            any(),
            any(),
          ),
        );
      },
    );

    test('returns Failure when storing decrypted key fails', () async {
      // Arrange
      when(
        () => mockRemoteDataSource.getEncryptedEncryptionKey(),
      ).thenAnswer((_) async => const Success(testResponseDto));

      when(
        () => mockEncryptionService.decryptEncryptionKeyWithRecoveryCode(
          testEncryptedKeyFromServer,
          testRecoveryCode,
        ),
      ).thenAnswer((_) async => testDecryptedKey);

      when(
        () => mockSecureStorageRepository.setEncryptionKey(testDecryptedKey),
      ).thenAnswer((_) async => const Failure<bool>('Storage error'));

      // Act
      final result = await useCase.call(testRecoveryCode);

      // Assert
      expect(result, isA<Failure<String>>());
      expect((result as Failure).message, 'Failed to store encryption key');

      verifyNever(() => mockEncryptionService.generateRecoveryCode());
    });

    test(
      'returns Success with new code even when backend update fails '
      '(key was restored)',
      () async {
        // Arrange
        when(
          () => mockRemoteDataSource.getEncryptedEncryptionKey(),
        ).thenAnswer((_) async => const Success(testResponseDto));

        when(
          () => mockEncryptionService.decryptEncryptionKeyWithRecoveryCode(
            testEncryptedKeyFromServer,
            testRecoveryCode,
          ),
        ).thenAnswer((_) async => testDecryptedKey);

        when(
          () => mockSecureStorageRepository.setEncryptionKey(testDecryptedKey),
        ).thenAnswer((_) async => const Success<bool>(true));

        when(
          () => mockEncryptionService.generateRecoveryCode(),
        ).thenReturn(testNewRecoveryCode);

        when(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            testNewRecoveryCode,
            testDecryptedKey,
          ),
        ).thenAnswer((_) async => testNewEncryptedKey);

        when(
          () => mockRemoteDataSource.updateEncryptedEncryptionKey(
            testNewEncryptedKey,
          ),
        ).thenAnswer((_) async => const Failure<void>('Network error'));

        // Act
        final result = await useCase.call(testRecoveryCode);

        // Assert
        // key was already restored, recovery code can be regenerated later
        expect(result, isA<Success<String>>());
        expect((result as Success).value, testNewRecoveryCode);
      },
    );

    test(
      'returns Failure when decryption fails (invalid recovery code)',
      () async {
        // Arrange
        when(
          () => mockRemoteDataSource.getEncryptedEncryptionKey(),
        ).thenAnswer((_) async => const Success(testResponseDto));

        when(
          () => mockEncryptionService.decryptEncryptionKeyWithRecoveryCode(
            testEncryptedKeyFromServer,
            testRecoveryCode,
          ),
        ).thenThrow(Exception('Decryption failed'));

        // Act
        final result = await useCase.call(testRecoveryCode);

        // Assert
        expect(result, isA<Failure<String>>());
        expect((result as Failure).message, 'Invalid recovery code');
      },
    );

    test('returns Failure when an unexpected exception is thrown', () async {
      // Arrange
      when(
        () => mockRemoteDataSource.getEncryptedEncryptionKey(),
      ).thenThrow(Exception('Unexpected error'));

      // Act
      final result = await useCase.call(testRecoveryCode);

      // Assert
      expect(result, isA<Failure<String>>());
      expect((result as Failure).message, 'Invalid recovery code');
    });
  });
}
