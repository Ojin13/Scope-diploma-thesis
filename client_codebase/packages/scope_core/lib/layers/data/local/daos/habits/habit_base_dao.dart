import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_id_mixin.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_base_table.dart';

// T = Table type extending HabitBaseTable
// E = Entity type corresponding to the table
abstract class HabitBaseDao<T extends HabitBaseTable, E> extends BaseDao<T, E>
    with HabitIdOperationsMixin<T, E> {
  HabitBaseDao(super.db, super.table);
}
