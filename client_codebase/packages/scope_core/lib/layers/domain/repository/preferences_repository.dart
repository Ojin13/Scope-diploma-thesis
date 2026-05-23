import 'package:scope_core/utils/result.dart';

abstract class PreferencesRepository {
  Future<Result<bool>> setValue({required String key, required String value});

  Future<Result<String>> getValue({required String key});

  Future<Result<String>> getOrInsertValue({
    required String key,
    required String value,
  });
  Future<Result<bool>> deleteRecord({required String key});

  Future<Result<bool>> recordExists({required String key});
}
