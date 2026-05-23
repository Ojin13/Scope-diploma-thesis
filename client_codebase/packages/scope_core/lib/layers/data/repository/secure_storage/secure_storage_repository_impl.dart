import 'package:injectable/injectable.dart';
import 'package:scope_core/constants/settings_keys.dart';
import 'package:scope_core/layers/data/local/data_sources/secure_storage_data_source.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: SecureStorageRepository)
class SecureStorageRepositoryImpl implements SecureStorageRepository {
  SecureStorageRepositoryImpl()
    : secureStorageDataSource = SecureStorageDataSource();

  final SecureStorageDataSource secureStorageDataSource;

  @override
  Future<Result<bool>> deleteEncryptionKey() {
    try {
      return secureStorageDataSource.deleteRecord(
        key: SettingKeys.encryptionKey,
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete encryption key';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return Future.value(const Failure(msg));
    }
  }

  @override
  Future<Result<String>> getEncryptionKey() {
    try {
      return secureStorageDataSource.getValue(key: SettingKeys.encryptionKey);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get encryption key';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return Future.value(const Failure(msg));
    }
  }

  @override
  Future<Result<bool>> setEncryptionKey(String key) {
    try {
      return secureStorageDataSource.setValue(
        key: SettingKeys.encryptionKey,
        value: key,
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set encryption key';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return Future.value(const Failure(msg));
    }
  }

  @override
  Future<Result<String>> getDatabasePassphrase() {
    try {
      return secureStorageDataSource.getValue(
        key: SettingKeys.databasePassphrase,
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get database passphrase';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return Future.value(const Failure(msg));
    }
  }

  @override
  Future<Result<bool>> setDatabasePassphrase(String passphrase) {
    try {
      return secureStorageDataSource.setValue(
        key: SettingKeys.databasePassphrase,
        value: passphrase,
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set database passphrase';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return Future.value(const Failure(msg));
    }
  }

  @override
  Future<Result<bool>> deleteDatabasePassphrase() {
    try {
      return secureStorageDataSource.deleteRecord(
        key: SettingKeys.databasePassphrase,
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete database passphrase';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return Future.value(const Failure(msg));
    }
  }

  @override
  Future<Result<String>> getHmacKey() {
    try {
      return secureStorageDataSource.getValue(key: SettingKeys.hmacKey);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get HMAC key';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return Future.value(const Failure(msg));
    }
  }

  @override
  Future<Result<bool>> setHmacKey(String key) {
    try {
      return secureStorageDataSource.setValue(
        key: SettingKeys.hmacKey,
        value: key,
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set HMAC key';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return Future.value(const Failure(msg));
    }
  }

  @override
  Future<Result<bool>> deleteHmacKey() {
    try {
      return secureStorageDataSource.deleteRecord(
        key: SettingKeys.hmacKey,
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete HMAC key';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return Future.value(const Failure(msg));
    }
  }
}
