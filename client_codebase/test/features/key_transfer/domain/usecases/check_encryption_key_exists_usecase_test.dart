import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/layers/domain/usecases/key_transfer/check_encryption_key_exists_usecase.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late CheckEncryptionKeyExistsUseCase usecase;
  late MockSecureStorageRepository mockSecureStorage;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockSecureStorage = MockSecureStorageRepository();
    usecase = CheckEncryptionKeyExistsUseCase(mockSecureStorage);
  });

  group('CheckEncryptionKeyExistsUseCase', () {
    group('when key exists', () {
      test('returns Success(true)', () async {
        // Arrange
        when(
          () => mockSecureStorage.getEncryptionKey(),
        ).thenAnswer((_) async => const Success<String>('existing-key'));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Success<bool>>());
        expect((result as Success).value, isTrue);
      });
    });

    group('when key does not exist', () {
      test(
        'returns Success(false) when getEncryptionKey returns Failure',
        () async {
          // Arrange
          when(
            () => mockSecureStorage.getEncryptionKey(),
          ).thenAnswer((_) async => const Failure<String>('Key not found'));

          // Act
          final result = await usecase(NoParams());

          // Assert
          expect(result, isA<Success<bool>>());
          expect((result as Success).value, isFalse);
        },
      );
    });
  });
}
