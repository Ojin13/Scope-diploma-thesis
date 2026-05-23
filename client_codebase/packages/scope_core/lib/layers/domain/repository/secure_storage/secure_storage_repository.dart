import 'package:scope_core/utils/result.dart';

abstract class SecureStorageRepository {
  Future<Result<String>> getEncryptionKey();
  Future<Result<bool>> setEncryptionKey(String key);
  Future<Result<bool>> deleteEncryptionKey();

  Future<Result<String>> getDatabasePassphrase();
  Future<Result<bool>> setDatabasePassphrase(String passphrase);
  Future<Result<bool>> deleteDatabasePassphrase();

  Future<Result<String>> getHmacKey();
  Future<Result<bool>> setHmacKey(String key);
  Future<Result<bool>> deleteHmacKey();
}
