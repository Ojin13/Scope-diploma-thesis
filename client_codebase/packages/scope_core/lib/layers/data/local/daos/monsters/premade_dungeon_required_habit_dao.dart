import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeon_required_habits_table.dart';

part 'premade_dungeon_required_habit_dao.g.dart';

@DriftAccessor(tables: [PremadeDungeonRequiredHabitsTable])
@lazySingleton
class PremadeDungeonRequiredHabitDao
    extends
        BaseDao<
          PremadeDungeonRequiredHabitsTable,
          PremadeDungeonRequiredHabitsTableData
        >
    with _$PremadeDungeonRequiredHabitDaoMixin {
  PremadeDungeonRequiredHabitDao(AppDatabase db)
    : super(db, db.premadeDungeonRequiredHabitsTable);

  Stream<List<PremadeDungeonRequiredHabitsTableData>> watchByDungeonId(
    String dungeonId,
  ) {
    return (select(premadeDungeonRequiredHabitsTable)
          ..where((t) => t.premadeDungeonId.equals(dungeonId))
          ..where((t) => t.isDeleted.equals(false)))
        .watch();
  }
}
