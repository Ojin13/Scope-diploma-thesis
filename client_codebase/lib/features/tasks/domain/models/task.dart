import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/projects/domain/models/project_selection.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'task.freezed.dart';

@freezed
abstract class Task with _$Task implements BaseModel {
  factory Task({
    required String id,
    required String name,
    required String description,
    required bool isCompleted,
    required Task? parentTask,
    required List<Task> subTasks,
    required TimePeriod timePeriod,
    required bool isDeleted,
    TaskPriorityType? priority,
    int? difficulty,
    Goal? linkedGoal,
    Project? project,

    // set when cloned from a premade template, so task detail renders read-only.
    // goes null via FK setNull when the template is deleted.
    String? premadeTaskId,
    @Default(0) int sortOrder,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _Task;
  Task._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory Task.empty(String id) {
    return Task(
      id: id,
      name: '',
      description: '',
      isCompleted: false,
      isDeleted: false,
      parentTask: null,
      subTasks: [],
      timePeriod: TimePeriod.empty(''),
    );
  }
  static const int customTaskSortOrder = 999999;

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}

extension TaskListX on List<Task> {
  int get numberOfCompletedTasks {
    return where((task) => task.isCompleted).length;
  }

  List<Task> filterByProjectSelection(ProjectSelection selection) {
    return where((task) {
      return switch (selection) {
        AllProjects() => true,
        PersonalProject() => task.project == null && task.linkedGoal == null,
        CustomProject(:final project) => task.project?.id == project.id,
        GoalSelection(:final goal) => _taskBelongsToGoalOrSubGoals(task, goal),
      };
    }).toList();
  }

  static bool _taskBelongsToGoalOrSubGoals(Task task, Goal goal) {
    final linkedGoalId = task.linkedGoal?.id;
    if (linkedGoalId == null) return false;
    if (linkedGoalId == goal.id) return true;
    return goal.subGoals.any(
      (subGoal) => _taskBelongsToGoalOrSubGoals(task, subGoal),
    );
  }

  ({List<Task> direct, Map<DateTime, List<Task>> byDay}) groupByDay() {
    final direct = <Task>[];
    final byDay = <DateTime, List<Task>>{};
    for (final task in this) {
      if (task.timePeriod.timePeriodType == TimePeriodType.day) {
        final dayKey = DateTime(
          task.timePeriod.timeValue.year,
          task.timePeriod.timeValue.month,
          task.timePeriod.timeValue.day,
        );
        byDay.putIfAbsent(dayKey, () => []).add(task);
      } else {
        direct.add(task);
      }
    }
    return (direct: direct, byDay: byDay);
  }
}

extension TaskX on Task {
  DateTime get taskDeadline {
    if (timePeriod.timePeriodType == TimePeriodType.day) {
      return timePeriod.timeValue;
    }
    if (timePeriod.timePeriodType == TimePeriodType.week) {
      return timePeriod.timeValue.getEndOfWeek();
    }
    if (timePeriod.timePeriodType == TimePeriodType.month) {
      return timePeriod.timeValue.getEndOfMonth();
    }
    if (timePeriod.timePeriodType == TimePeriodType.year) {
      return timePeriod.timeValue.getEndOfYear();
    }
    return timePeriod.timeValue;
  }

  // tasks materialized after their deadline (e.g. a Monday daily created on
  // Thursday when a sub-goal unlocked late) are not counted as missed.
  bool get isMissed {
    if (isCompleted) return false;
    if (createdAt.isAfter(taskDeadline)) return false;
    return taskDeadline.isBeforeThisDay();
  }

  bool isDescendantOf(Task potentialAncestor) {
    for (final subTask in potentialAncestor.subTasks) {
      if (subTask.id == id) {
        return true;
      }
      if (isDescendantOf(subTask)) {
        return true;
      }
    }
    return false;
  }

  Set<String> getAllDescendantIds() {
    final ids = <String>{};
    for (final subTask in subTasks) {
      ids
        ..add(subTask.id)
        ..addAll(subTask.getAllDescendantIds());
    }
    return ids;
  }

  int get totalDescendantCount =>
      subTasks.length +
      subTasks.fold<int>(0, (sum, st) => sum + st.totalDescendantCount);

  bool canHaveAsParent(Task candidateParent) {
    if (candidateParent.id == id) {
      return false;
    }
    if (candidateParent.isDescendantOf(this)) {
      return false;
    }
    // parent period must be equal or longer (day=0, week=1, month=2, year=3)
    final currentPeriodIndex = TimePeriodType.values.indexOf(
      timePeriod.timePeriodType,
    );
    final candidatePeriodIndex = TimePeriodType.values.indexOf(
      candidateParent.timePeriod.timePeriodType,
    );

    if (candidatePeriodIndex < currentPeriodIndex) {
      return false;
    }

    return true;
  }
}
