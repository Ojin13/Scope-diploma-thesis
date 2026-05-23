import 'package:scope/features/monsters/data/mappers/premade_dungeon_required_habit_mapper.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon_required_habit.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_required_habit_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeon_required_habits_table.dart';

class PremadeDungeonRequiredHabitSourceFactory {
  static String dataSourceKey = 'premade_dungeon_required_habit';

  static LocalDbDataSource<
    PremadeDungeonRequiredHabit,
    PremadeDungeonRequiredHabitsTableData
  >
  createSource(
    PremadeDungeonRequiredHabitDao premadeDungeonRequiredHabitDao,
  ) {
    return LocalDbDataSource<
      PremadeDungeonRequiredHabit,
      PremadeDungeonRequiredHabitsTableData
    >(
      localSourceDao:
          premadeDungeonRequiredHabitDao
              as BaseDao<
                PremadeDungeonRequiredHabitsTable,
                PremadeDungeonRequiredHabitsTableData
              >,
      toEntity: PremadeDungeonRequiredHabitMapper.toEntity,
      toDomain: PremadeDungeonRequiredHabitMapper.toDomain,
      decryptFunction: (value) async => value,
      encryptFunction: (value) async => value,
      entityName: 'premade_dungeon_required_habit',
    );
  }
}
