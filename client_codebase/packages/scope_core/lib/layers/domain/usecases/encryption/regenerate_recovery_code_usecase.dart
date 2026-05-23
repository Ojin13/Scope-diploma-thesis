import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

// Invalidates the old recovery code. Caller must show the new one to the
// user so they can save it.
@injectable
class RegenerateRecoveryCodeUseCase implements UseCase<String, NoParams> {
  RegenerateRecoveryCodeUseCase(
    this._secureStorageRepository,
    this._encryptionService,
    this._remoteDataSource,
  );

  final SecureStorageRepository _secureStorageRepository;
  final EncryptionService _encryptionService;
  final RemoteDbDataSource _remoteDataSource;

  @override
  Future<Result<String>> call(NoParams params) async {
    LoggerService.logDebug(
      'RegenerateRecoveryCodeUseCase: regenerating recovery code',
    );
    try {
      final keyResult = await _secureStorageRepository.getEncryptionKey();

      switch (keyResult) {
        case Failure(:final message):
          LoggerService.logErrorToCrashlytics(
            message: 'Failed to get encryption key: $message',
          );
          return const Failure('No encryption key found');
        case Success(:final value):
          if (value.isEmpty) {
            return const Failure('No encryption key found');
          }

          final newRecoveryCode = _encryptionService.generateRecoveryCode();

          final encryptedKey = await _encryptionService
              .encryptEncryptionKeyWithRecoveryCode(newRecoveryCode, value);

          final updateResult = await _remoteDataSource
              .updateEncryptedEncryptionKey(encryptedKey);

          switch (updateResult) {
            case Failure(:final message):
              LoggerService.logErrorToCrashlytics(
                message: 'Failed to update encrypted key: $message',
              );
              return Failure(message);
            case Success():
              LoggerService.logDebug('Recovery code regenerated successfully');
              return Success(newRecoveryCode);
          }
      }
    } on Exception catch (e, stackTrace) {
      LoggerService.logErrorToCrashlytics(
        message: 'Failed to regenerate recovery code',
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure('Failed to regenerate recovery code');
    }
  }
}
