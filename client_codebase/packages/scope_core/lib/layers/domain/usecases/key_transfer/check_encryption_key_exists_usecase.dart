import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

// Used after login to decide whether key recovery is needed.
@injectable
class CheckEncryptionKeyExistsUseCase implements UseCase<bool, NoParams> {
  CheckEncryptionKeyExistsUseCase(this._secureStorage);
  final SecureStorageRepository _secureStorage;

  @override
  Future<Result<bool>> call(NoParams _) async {
    try {
      final result = await _secureStorage.getEncryptionKey();
      final exists = result.getValue() != null;
      LoggerService.logDebug(
        'Encryption key exists in secure storage: $exists',
      );
      return Success(exists);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to check if encryption key exists';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
