import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/habits/habits_table.dart';

part 'habit_dao.g.dart';

@DriftAccessor(tables: [HabitsTable])
@lazySingleton
class HabitDao extends BaseDao<HabitsTable, HabitsTableData>
    with _$HabitDaoMixin {
  HabitDao(AppDatabase db) : super(db, db.habitsTable);

  // Finds the source habit a given premade habit was created from.
  Future<HabitsTableData?> getPublishedByPremadeHabitId(
    String premadeHabitId,
  ) async {
    return (select(habitsTable)
          ..where((h) => h.premadeHabitId.equals(premadeHabitId))
          ..where((h) => h.isPublished.equals(true)))
        .getSingleOrNull();
  }

  Future<List<HabitsTableData>> getByPremadeHabitId(
    String premadeHabitId,
  ) async {
    return (select(habitsTable)
          ..where((h) => h.premadeHabitId.equals(premadeHabitId))
          ..where((h) => h.isDeleted.equals(false)))
        .get();
  }
}
