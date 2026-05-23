import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

// User-created projects. The Personal project is virtual: tasks and
// entries with projectId = null belong to it, so it never has a row.
class ProjectsTable extends BaseTable {
  // Encrypted at rest.
  TextColumn get name => text()();

  // Encrypted at rest.
  TextColumn get description => text().withDefault(const Constant(''))();

  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();

  static String userIdColumnKey = 'user_id';
}
