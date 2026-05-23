import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

// Fetches the encrypted key from the server, decrypts with the recovery
// code, then rotates to a fresh recovery code. Returns the new code so
// the caller can show it to the user.
@injectable
class RestoreKeyFromRecoveryCodeUseCase implements UseCase<String, String> {
  RestoreKeyFromRecoveryCodeUseCase(
    this._remoteDataSource,
    this._encryptionService,
    this._secureStorageRepository,
  );
  final RemoteDbDataSource _remoteDataSource;
  final EncryptionService _encryptionService;
  final SecureStorageRepository _secureStorageRepository;

  @override
  Future<Result<String>> call(String recoveryCode) async {
    LoggerService.logDebug(
      'RestoreKeyFromRecoveryCodeUseCase: restoring encryption key from recovery code',
    );
    try {
      final response = await _remoteDataSource.getEncryptedEncryptionKey();

      switch (response) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          // Format is salt.encryptedKey.
          final decryptedKey = await _encryptionService
              .decryptEncryptionKeyWithRecoveryCode(
                value.encryptedEncryptionKey,
                recoveryCode,
              );

          final storeResult = await _secureStorageRepository.setEncryptionKey(
            decryptedKey,
          );

          if (storeResult is Failure) {
            return const Failure('Failed to store encryption key');
          }

          LoggerService.logDebug('Encryption key restored from recovery code');

          // Rotate the recovery code so the old one stops working.
          final newRecoveryCode = _encryptionService.generateRecoveryCode();

          final encryptedKey = await _encryptionService
              .encryptEncryptionKeyWithRecoveryCode(
                newRecoveryCode,
                decryptedKey,
              );

          final updateResult = await _remoteDataSource
              .updateEncryptedEncryptionKey(encryptedKey);

          switch (updateResult) {
            case Failure(:final message):
              // The key was restored but the new recovery code failed to
              // upload. Still return the new code so the user can save it;
              // they can retry rotation later.
              LoggerService.logErrorToCrashlytics(
                message:
                    'Key restored but failed to update new recovery code: $message',
              );
              return Success(newRecoveryCode);
            case Success():
              LoggerService.logDebug(
                'New recovery code generated after restore',
              );
              return Success(newRecoveryCode);
          }
      }
    } on Exception catch (e, stackTrace) {
      LoggerService.logErrorToCrashlytics(
        message: 'Failed to restore encryption key',
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure('Invalid recovery code');
    }
  }
}
