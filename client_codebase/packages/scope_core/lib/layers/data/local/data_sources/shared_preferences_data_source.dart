import 'package:scope_core/layers/domain/repository/preferences_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesDataSource implements PreferencesRepository {
  @override
  Future<Result<bool>> setValue({
    required String key,
    required String value,
  }) async {
    final asyncPrefs = SharedPreferencesAsync();

    try {
      await asyncPrefs.setString(key, value);
      return const Success(true);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set value in shared preferences';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<String>> getValue({required String key}) async {
    final asyncPrefs = SharedPreferencesAsync();

    try {
      final value = await asyncPrefs.getString(key);

      if (value == null) {
        final msg = 'Value for key $key not found in shared preferences';
        LoggerService.logWarning(msg);
        return Failure(msg);
      }
      return Success(value);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get value from shared preferences';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> deleteRecord({required String key}) async {
    final asyncPrefs = SharedPreferencesAsync();
    try {
      await asyncPrefs.remove(key);
      return const Success(true);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete record from shared preferences';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> recordExists({required String key}) async {
    final asyncPrefs = SharedPreferencesAsync();

    try {
      final exists = await asyncPrefs.containsKey(key);
      return Success(exists);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to check if record exists in shared preferences';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<String>> getOrInsertValue({
    required String key,
    required String value,
  }) async {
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
  }
}
