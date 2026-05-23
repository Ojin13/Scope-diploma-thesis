import 'package:collection/collection.dart';
import 'package:scope/features/tasks/presentation/global_bloc/tasks_bloc.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class TasksBuildPredicate {
  static const ListEquality<dynamic> _listEquality = ListEquality();

  static bool shouldRebuild({
    required TasksBlocState previous,
    required TasksBlocState current,
    required DateTime date,
    required TimePeriodType timePeriodType,
  }) {
    final prevTasks =
        previous.tasksForTimePeriod[timePeriodType]?[date.toReadableDate()] ??
        [];
    final currTasks =
        current.tasksForTimePeriod[timePeriodType]?[date.toReadableDate()] ??
        [];
    if (!_listEquality.equals(prevTasks, currTasks)) {
      return true;
    }

    if (!identical(previous.journalEntries, current.journalEntries)) {
      return true;
    }
    return !identical(previous.allGoals, current.allGoals);
  }
}
