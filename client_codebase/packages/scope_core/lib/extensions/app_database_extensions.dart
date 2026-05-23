import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

extension AppDatabaseSyncX on AppDatabase {
  // Wraps the body in a transaction where FK checks only run at commit.
  // That way we can insert rows in any order inside the transaction.
  Future<Result<void>> executeWithDeferredForeignKeys(
    Future<Result<void>> Function() body,
  ) async {
    try {
      return await transaction(() async {
        await customStatement('PRAGMA defer_foreign_keys = ON');
        return body();
      });
    } on Exception catch (e, stackTrace) {
      const msg = 'Transaction with deferred foreign keys failed';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
