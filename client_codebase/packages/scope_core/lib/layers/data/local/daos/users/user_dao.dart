import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

part 'user_dao.g.dart';

@DriftAccessor(tables: [UsersTable])
@lazySingleton
class UserDao extends BaseDao<UsersTable, UsersTableData> with _$UserDaoMixin {
  UserDao(AppDatabase db) : super(db, db.usersTable);

  // Returns the current device user's lastResetAtUtc. Production has at
  // most one user row, but tests can seed several, so this takes the
  // first. Null means no user yet or the column was never populated.
  Future<DateTime?> getCurrentUserLastResetAtUtc() async {
    final rows = await select(attachedDatabase.usersTable).get();
    if (rows.isEmpty) {
      return null;
    }
    return rows.first.lastResetAtUtc;
  }

  // Stores the server's ResetAt on the local user row. Runs after every
  // successful sync and after remote-reset recovery so the next sync
  // request carries the right clientResetAtUtc. needsSync stays false,
  // the column is client-only and never uploaded.
  Future<void> setCurrentUserLastResetAtUtc(DateTime? value) async {
    await (update(attachedDatabase.usersTable)..where(
          (_) => const Constant(true),
        ))
        .write(UsersTableCompanion(lastResetAtUtc: Value(value)));
  }
}
