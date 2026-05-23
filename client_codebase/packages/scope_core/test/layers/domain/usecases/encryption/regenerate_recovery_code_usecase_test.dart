import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/layers/domain/usecases/encryption/regenerate_recovery_code_usecase.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockSecureStorageRepository mockSecureStorageRepository;
  late MockEncryptionService mockEncryptionService;
  late MockRemoteDbDataSource mockRemoteDataSource;
  late RegenerateRecoveryCodeUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockSecureStorageRepository = MockSecureStorageRepository();
    mockEncryptionService = MockEncryptionService();
    mockRemoteDataSource = MockRemoteDbDataSource();
    useCase = RegenerateRecoveryCodeUseCase(
      mockSecureStorageRepository,
      mockEncryptionService,
      mockRemoteDataSource,
    );
  });

  const testEncryptionKey = 'test-encryption-key-base64';
  const testNewRecoveryCode = 'ABCD-EFGH-IJKL-MNOP';
  const testEncryptedKey = 'salt.encryptedKeyBase64';

  group('RegenerateRecoveryCodeUseCase', () {
    test(
      'returns Success with new recovery code when all steps succeed',
      () async {
        // Arrange
        when(
          () => mockSecureStorageRepository.getEncryptionKey(),
        ).thenAnswer((_) async => const Success(testEncryptionKey));

        when(
          () => mockEncryptionService.generateRecoveryCode(),
        ).thenReturn(testNewRecoveryCode);

        when(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            testNewRecoveryCode,
            testEncryptionKey,
          ),
        ).thenAnswer((_) async => testEncryptedKey);

        when(
          () => mockRemoteDataSource.updateEncryptedEncryptionKey(
            testEncryptedKey,
          ),
        ).thenAnswer((_) async => const Success<void>(null));

        // Act
        final result = await useCase.call(NoParams());

        // Assert
        expect(result, isA<Success<String>>());
        expect((result as Success).value, testNewRecoveryCode);

        verify(() => mockSecureStorageRepository.getEncryptionKey()).called(1);
        verify(() => mockEncryptionService.generateRecoveryCode()).called(1);
        verify(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            testNewRecoveryCode,
            testEncryptionKey,
          ),
        ).called(1);
        verify(
          () => mockRemoteDataSource.updateEncryptedEncryptionKey(
            testEncryptedKey,
          ),
        ).called(1);
      },
    );

    test(
      'returns Failure when secure storage fails to get encryption key',
      () async {
        // Arrange
        when(
          () => mockSecureStorageRepository.getEncryptionKey(),
        ).thenAnswer((_) async => const Failure('Storage error'));

        // Act
        final result = await useCase.call(NoParams());

        // Assert
        expect(result, isA<Failure<String>>());
        expect((result as Failure).message, 'No encryption key found');

        verify(() => mockSecureStorageRepository.getEncryptionKey()).called(1);
        verifyNever(() => mockEncryptionService.generateRecoveryCode());
      },
    );

    test('returns Failure when encryption key is empty', () async {
      // Arrange
      when(
        () => mockSecureStorageRepository.getEncryptionKey(),
      ).thenAnswer((_) async => const Success(''));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<String>>());
      expect((result as Failure).message, 'No encryption key found');

      verify(() => mockSecureStorageRepository.getEncryptionKey()).called(1);
      verifyNever(() => mockEncryptionService.generateRecoveryCode());
    });

    test('returns Failure when backend update fails', () async {
      // Arrange
      when(
        () => mockSecureStorageRepository.getEncryptionKey(),
      ).thenAnswer((_) async => const Success(testEncryptionKey));

      when(
        () => mockEncryptionService.generateRecoveryCode(),
      ).thenReturn(testNewRecoveryCode);

      when(
        () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
          testNewRecoveryCode,
          testEncryptionKey,
        ),
      ).thenAnswer((_) async => testEncryptedKey);

      when(
        () =>
            mockRemoteDataSource.updateEncryptedEncryptionKey(testEncryptedKey),
      ).thenAnswer((_) async => const Failure('Network error'));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<String>>());
      expect((result as Failure).message, 'Network error');
    });

    test('returns Failure when an exception is thrown', () async {
      // Arrange
      when(
        () => mockSecureStorageRepository.getEncryptionKey(),
      ).thenThrow(Exception('Unexpected error'));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<String>>());
      expect((result as Failure).message, 'Failed to regenerate recovery code');
    });

    test('returns Failure when encryption throws an exception', () async {
      // Arrange
      when(
        () => mockSecureStorageRepository.getEncryptionKey(),
      ).thenAnswer((_) async => const Success(testEncryptionKey));

      when(
        () => mockEncryptionService.generateRecoveryCode(),
      ).thenReturn(testNewRecoveryCode);

      when(
        () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
          testNewRecoveryCode,
          testEncryptionKey,
        ),
      ).thenThrow(Exception('Encryption failed'));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<String>>());
      expect((result as Failure).message, 'Failed to regenerate recovery code');
    });
  });
}
