import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:scope_core/layers/domain/repository/preferences_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

class SecureStorageDataSource implements PreferencesRepository {
  @override
  Future<Result<bool>> deleteRecord({required String key}) async {
    const storage = FlutterSecureStorage();
    try {
      await storage.delete(key: key);
      return const Success(true);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete record from secure storage';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<String>> getOrInsertValue({
    required String key,
    required String value,
  }) async {
    try {
      final getResult = await getValue(key: key);

      if (getResult case Success(:final value)) {
        return Success(value);
      }

      final insertResult = await setValue(key: key, value: value);
      switch (insertResult) {
        case Success():
          return Success(value);
        case Failure(:final message):
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get or insert value in secure storage';
      LoggerService.logError(msg, e, stackTrace);
      return Future.value(const Failure(msg));
    }
  }

  @override
  Future<Result<String>> getValue({required String key}) async {
    const storage = FlutterSecureStorage();

    try {
      final value = await storage.read(key: key);
      if (value == null) {
        final msg = 'Value for key $key not found in secure storage';
        LoggerService.logWarning(msg);
        return Failure(msg);
      }
      return Success(value);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get value from secure storage';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> recordExists({required String key}) async {
    const storage = FlutterSecureStorage();

    try {
      final exists = await storage.containsKey(key: key);
      return Success(exists);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to check if record exists in secure storage';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> setValue({
    required String key,
    required String value,
  }) async {
    const storage = FlutterSecureStorage();
    try {
      await storage.write(key: key, value: value);
      return const Success(true);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set value in secure storage';
      LoggerService.logError(msg, e, stackTrace);
      return Future.value(const Failure(msg));
    }
  }
}
