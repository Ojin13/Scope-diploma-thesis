import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/models/task_search_enums.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

typedef TaskFilterPredicate = bool Function(Task task);

class TaskFilterService {
  List<Task> filter({
    required List<Task> tasks,
    String searchQuery = '',
    TaskPriorityType? priority,
    TaskCompletionFilter completionFilter = TaskCompletionFilter.all,
    int? difficulty,
    TimePeriodType? timePeriodType,
    TaskFilterPredicate? customFilter,
  }) {
    var result = tasks.toList();

    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      result = result
          .where((task) => task.name.toLowerCase().contains(query))
          .toList();
    }

    if (priority != null) {
      result = result.where((task) => task.priority == priority).toList();
    }

    switch (completionFilter) {
      case TaskCompletionFilter.completed:
        result = result.where((task) => task.isCompleted).toList();
      case TaskCompletionFilter.incomplete:
        result = result.where((task) => !task.isCompleted).toList();
      case TaskCompletionFilter.missed:
        result = result.where((task) => task.isMissed).toList();
      case TaskCompletionFilter.all:
        break;
    }

    if (difficulty != null) {
      result = result.where((task) => task.difficulty == difficulty).toList();
    }

    if (timePeriodType != null) {
      result = result
          .where((task) => task.timePeriod.timePeriodType == timePeriodType)
          .toList();
    }

    if (customFilter != null) {
      result = result.where(customFilter).toList();
    }

    return result;
  }

  List<Task> sort({
    required List<Task> tasks,
    required TaskSortField sortField,
  }) {
    return tasks.toList()..sort((a, b) {
      return switch (sortField) {
        TaskSortField.priority => () {
          final aPriority = a.priority?.priorityNumericValue ?? 0;
          final bPriority = b.priority?.priorityNumericValue ?? 0;
          return bPriority.compareTo(aPriority);
        }(),
        TaskSortField.difficulty => () {
          final aDifficulty = a.difficulty ?? 0;
          final bDifficulty = b.difficulty ?? 0;
          return bDifficulty.compareTo(aDifficulty);
        }(),
        TaskSortField.deadline => a.taskDeadline.compareTo(b.taskDeadline),
        TaskSortField.newest => b.createdAt.compareTo(a.createdAt),
      };
    });
  }

  List<Task> filterAndSort({
    required List<Task> tasks,
    required TaskSortField sortField,
    String searchQuery = '',
    TaskPriorityType? priority,
    TaskCompletionFilter completionFilter = TaskCompletionFilter.all,
    int? difficulty,
    TimePeriodType? timePeriodType,
    TaskFilterPredicate? customFilter,
  }) {
    final filtered = filter(
      tasks: tasks,
      searchQuery: searchQuery,
      priority: priority,
      completionFilter: completionFilter,
      difficulty: difficulty,
      timePeriodType: timePeriodType,
      customFilter: customFilter,
    );
    return sort(tasks: filtered, sortField: sortField);
  }
}
