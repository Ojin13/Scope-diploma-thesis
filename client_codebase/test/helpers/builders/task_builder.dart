import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';

import 'time_period_builder.dart';

class TaskBuilder {
  String _id = 'test-task-id';
  String _name = 'Test Task';
  String _description = 'Test task description';
  TaskPriorityType? _priority = TaskPriorityType.normal;
  int? _difficulty = 3;
  bool _isCompleted = false;
  bool _isDeleted = false;
  Task? _parentTask;
  List<Task> _subTasks = [];
  TimePeriod _timePeriod = TimePeriodBuilder().build();
  Goal? _linkedGoal;
  Project? _project;
  int _sortOrder = 0;
  DateTime _createdAt = DateTime(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);

  TaskBuilder withId(String id) {
    _id = id;
    return this;
  }

  TaskBuilder withName(String name) {
    _name = name;
    return this;
  }

  TaskBuilder withDescription(String description) {
    _description = description;
    return this;
  }

  TaskBuilder withPriority(TaskPriorityType? priority) {
    _priority = priority;
    return this;
  }

  TaskBuilder withDifficulty(int? difficulty) {
    _difficulty = difficulty;
    return this;
  }

  TaskBuilder completed() {
    _isCompleted = true;
    return this;
  }

  TaskBuilder withIsCompleted({required bool isCompleted}) {
    _isCompleted = isCompleted;
    return this;
  }

  TaskBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  TaskBuilder withParent(Task parent) {
    _parentTask = parent;
    return this;
  }

  TaskBuilder withSubTasks(List<Task> subTasks) {
    _subTasks = subTasks;
    return this;
  }

  TaskBuilder withTimePeriod(TimePeriod timePeriod) {
    _timePeriod = timePeriod;
    return this;
  }

  TaskBuilder withProject(Project? project) {
    _project = project;
    return this;
  }

  TaskBuilder withLinkedGoal(Goal goal) {
    _linkedGoal = goal;
    return this;
  }

  TaskBuilder withSortOrder(int sortOrder) {
    _sortOrder = sortOrder;
    return this;
  }

  TaskBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  TaskBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  Task build() => Task(
    id: _id,
    name: _name,
    description: _description,
    priority: _priority,
    difficulty: _difficulty,
    isCompleted: _isCompleted,
    isDeleted: _isDeleted,
    parentTask: _parentTask,
    subTasks: _subTasks,
    timePeriod: _timePeriod,
    linkedGoal: _linkedGoal,
    project: _project,
    sortOrder: _sortOrder,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
  );
}
