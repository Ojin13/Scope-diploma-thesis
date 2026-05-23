import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/achievements/user_achievements_table.dart';

part 'user_achievement_dao.g.dart';

@DriftAccessor(tables: [UserAchievementsTable])
@lazySingleton
class UserAchievementDao
    extends BaseDao<UserAchievementsTable, UserAchievementsTableData>
    with _$UserAchievementDaoMixin {
  UserAchievementDao(AppDatabase db) : super(db, db.userAchievementsTable);

  Future<bool> hasBeenUnlocked(String definitionId) async {
    final results =
        await (select(table)
              ..where(
                (tbl) => tbl.achievementDefinitionId.equals(definitionId),
              )
              ..where((tbl) => tbl.isDeleted.equals(false))
              ..limit(1))
            .get();
    return results.isNotEmpty;
  }
}
