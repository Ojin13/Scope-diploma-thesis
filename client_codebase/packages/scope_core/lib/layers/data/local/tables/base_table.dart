import 'package:drift/drift.dart';

// Defines shared columns for all tables in the database.
abstract class BaseTable extends Table {
  TextColumn get id => text().withLength(max: 256)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAtUtc => dateTime()();
  BoolColumn get needsSync => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn? get operationId => text().nullable().withLength(max: 256)();

  @override
  Set<Column> get primaryKey => {id};

  static String idColumnKey = 'id';
  static String updatedAtColumnKey = 'updated_at_utc';
  static String needsSyncColumnKey = 'needs_sync';
  static String isDeletedColumnKey = 'is_deleted';
  static String createdAtColumnKey = 'created_at';
  static String operationIdColumnKey = 'operation_id';
}
