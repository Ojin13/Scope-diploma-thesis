import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';

// Drift-backed UnitOfWork, just forwards to AppDatabase.transaction.
@LazySingleton(as: UnitOfWork)
class DriftUnitOfWork implements UnitOfWork {
  DriftUnitOfWork(this._database);

  final AppDatabase _database;

  @override
  Future<T> transaction<T>(Future<T> Function() action) {
    return _database.transaction(action);
  }
}
