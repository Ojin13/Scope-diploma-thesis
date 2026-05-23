import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class UserAchievementsTable extends BaseTable {
  TextColumn get achievementDefinitionId => text()();
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();
  DateTimeColumn get achievedAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {userId, achievementDefinitionId},
  ];
}
