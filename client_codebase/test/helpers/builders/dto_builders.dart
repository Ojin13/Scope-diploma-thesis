import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/dto/delete_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_completion_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_creation_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_update_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/link_task_to_goal_dto.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/usecases/dto/journal_entry_creation_dto.dart';
import 'package:scope/features/journal/domain/usecases/dto/journal_entry_update_dto.dart';
import 'package:scope/features/soldiers/domain/usecases/dto/soldier_update_dto.dart';
import 'package:scope/features/soldiers/domain/usecases/dto/stat_allocation_dto.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/usecases/dto/change_parent_task_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/change_task_deadline_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/delete_task_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_completion_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_creation_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_modification_dto.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';

import 'goal_builder.dart';
import 'journal_entry_builder.dart';
import 'task_builder.dart';
import 'time_period_builder.dart';

class TaskCreationDtoBuilder {
  String _name = 'New Task';
  String _description = 'New task description';
  TaskPriorityType? _priority = TaskPriorityType.normal;
  int? _difficulty = 3;
  TimePeriodType _timePeriodType = TimePeriodType.day;
  DateTime _timePeriodValue = DateTime(2025, 6, 15);
  Task? _parentTask;
  List<Task>? _subTasks;
  String? _goalId;

  TaskCreationDtoBuilder withName(String name) {
    _name = name;
    return this;
  }

  TaskCreationDtoBuilder withDescription(String desc) {
    _description = desc;
    return this;
  }

  TaskCreationDtoBuilder withPriority(TaskPriorityType? p) {
    _priority = p;
    return this;
  }

  TaskCreationDtoBuilder withDifficulty(int? d) {
    _difficulty = d;
    return this;
  }

  TaskCreationDtoBuilder withTimePeriodType(TimePeriodType type) {
    _timePeriodType = type;
    return this;
  }

  TaskCreationDtoBuilder withTimePeriodValue(DateTime value) {
    _timePeriodValue = value;
    return this;
  }

  TaskCreationDtoBuilder withParentTask(Task task) {
    _parentTask = task;
    return this;
  }

  TaskCreationDtoBuilder withSubTasks(List<Task> tasks) {
    _subTasks = tasks;
    return this;
  }

  TaskCreationDtoBuilder withGoalId(String id) {
    _goalId = id;
    return this;
  }

  TaskCreationDto build() => TaskCreationDto(
    name: _name,
    description: _description,
    priority: _priority,
    difficulty: _difficulty,
    timePeriodType: _timePeriodType,
    timePeriodValue: _timePeriodValue,
    parentTask: _parentTask,
    subTasks: _subTasks,
    goalId: _goalId,
  );
}

class TaskModificationDtoBuilder {
  Task _originalTask = TaskBuilder().build();
  String? _name;
  String? _description;
  TaskPriorityType? _priority;
  int? _difficulty;
  TimePeriodType? _timePeriodType;
  DateTime? _timePeriodValue;
  Task? _parentTask;
  List<Task>? _subTasks;

  TaskModificationDtoBuilder withOriginalTask(Task task) {
    _originalTask = task;
    return this;
  }

  TaskModificationDtoBuilder withName(String name) {
    _name = name;
    return this;
  }

  TaskModificationDtoBuilder withDescription(String desc) {
    _description = desc;
    return this;
  }

  TaskModificationDtoBuilder withPriority(TaskPriorityType p) {
    _priority = p;
    return this;
  }

  TaskModificationDtoBuilder withDifficulty(int d) {
    _difficulty = d;
    return this;
  }

  TaskModificationDtoBuilder withTimePeriodType(TimePeriodType type) {
    _timePeriodType = type;
    return this;
  }

  TaskModificationDtoBuilder withTimePeriodValue(DateTime value) {
    _timePeriodValue = value;
    return this;
  }

  TaskModificationDtoBuilder withParentTask(Task task) {
    _parentTask = task;
    return this;
  }

  TaskModificationDtoBuilder withSubTasks(List<Task> tasks) {
    _subTasks = tasks;
    return this;
  }

  TaskModificationDto build() => TaskModificationDto(
    originalTask: _originalTask,
    name: _name,
    description: _description,
    priority: _priority,
    difficulty: _difficulty,
    timePeriodType: _timePeriodType,
    timePeriodValue: _timePeriodValue,
    parentTask: _parentTask,
    subTasks: _subTasks,
  );
}

class TaskCompletionDtoBuilder {
  Task _originalTask = TaskBuilder().build();
  bool _isCompleted = true;
  bool _completeSubtasks = false;

  TaskCompletionDtoBuilder withOriginalTask(Task task) {
    _originalTask = task;
    return this;
  }

  TaskCompletionDtoBuilder asCompleted() {
    _isCompleted = true;
    return this;
  }

  TaskCompletionDtoBuilder asUncompleted() {
    _isCompleted = false;
    return this;
  }

  TaskCompletionDtoBuilder withCompleteSubtasks({required bool value}) {
    _completeSubtasks = value;
    return this;
  }

  TaskCompletionDto build() => TaskCompletionDto(
    originalTask: _originalTask,
    isCompleted: _isCompleted,
    completeSubtasks: _completeSubtasks,
  );
}

class DeleteTaskDtoBuilder {
  Task _task = TaskBuilder().build();
  bool _deleteSubtasks = false;

  DeleteTaskDtoBuilder withTask(Task task) {
    _task = task;
    return this;
  }

  DeleteTaskDtoBuilder withDeleteSubtasks({required bool value}) {
    _deleteSubtasks = value;
    return this;
  }

  DeleteTaskDto build() =>
      DeleteTaskDto(task: _task, deleteSubtasks: _deleteSubtasks);
}

class ChangeParentTaskDtoBuilder {
  Task _task = TaskBuilder().build();
  Task? _newParentTask;

  ChangeParentTaskDtoBuilder withTask(Task task) {
    _task = task;
    return this;
  }

  ChangeParentTaskDtoBuilder withNewParent(Task? parent) {
    _newParentTask = parent;
    return this;
  }

  ChangeParentTaskDto build() =>
      ChangeParentTaskDto(task: _task, newParentTask: _newParentTask);
}

class ChangeTaskDeadlineDtoBuilder {
  Task _task = TaskBuilder().build();
  DateTime _newTimePeriodValue = DateTime(2025, 7);

  ChangeTaskDeadlineDtoBuilder withTask(Task task) {
    _task = task;
    return this;
  }

  ChangeTaskDeadlineDtoBuilder withNewTimePeriodValue(DateTime value) {
    _newTimePeriodValue = value;
    return this;
  }

  ChangeTaskDeadlineDto build() => ChangeTaskDeadlineDto(
    task: _task,
    newTimePeriodValue: _newTimePeriodValue,
  );
}

class GoalCreationDtoBuilder {
  String _name = 'New Goal';
  String _description = 'New goal description';
  TimePeriod _timePeriod = TimePeriodBuilder().build();
  GoalCategoryType? _category = GoalCategoryType.fitness;
  DateTime _started = DateTime(2025, 6, 15);
  DateTime? _deadline;
  String? _parentGoalId;
  bool _allowUnorderedCompletion = false;

  GoalCreationDtoBuilder withName(String name) {
    _name = name;
    return this;
  }

  GoalCreationDtoBuilder withDescription(String desc) {
    _description = desc;
    return this;
  }

  GoalCreationDtoBuilder withTimePeriod(TimePeriod tp) {
    _timePeriod = tp;
    return this;
  }

  GoalCreationDtoBuilder withCategory(GoalCategoryType cat) {
    _category = cat;
    return this;
  }

  GoalCreationDtoBuilder withDeadline(DateTime deadline) {
    _deadline = deadline;
    return this;
  }

  GoalCreationDtoBuilder withStarted(DateTime started) {
    _started = started;
    return this;
  }

  GoalCreationDtoBuilder withParentGoalId(String id) {
    _parentGoalId = id;
    return this;
  }

  GoalCreationDtoBuilder withAllowUnorderedCompletion({required bool allow}) {
    _allowUnorderedCompletion = allow;
    return this;
  }

  GoalCreationDto build() => GoalCreationDto(
    name: _name,
    description: _description,
    timePeriod: _timePeriod,
    category: _category,
    started: _started,
    deadline: _deadline,
    parentGoalId: _parentGoalId,
    allowUnorderedCompletion: _allowUnorderedCompletion,
  );
}

class GoalCompletionDtoBuilder {
  Goal _goal = GoalBuilder().build();
  bool _isCompleted = true;

  GoalCompletionDtoBuilder withGoal(Goal goal) {
    _goal = goal;
    return this;
  }

  GoalCompletionDtoBuilder asCompleted() {
    _isCompleted = true;
    return this;
  }

  GoalCompletionDtoBuilder asUncompleted() {
    _isCompleted = false;
    return this;
  }

  GoalCompletionDto build() => GoalCompletionDto(
    goal: _goal,
    isCompleted: _isCompleted,
  );
}

class GoalUpdateDtoBuilder {
  Goal _goal = GoalBuilder().build();
  String? _name;
  String? _description;
  TimePeriod? _timePeriod;
  GoalCategoryType? _category;

  GoalUpdateDtoBuilder withGoal(Goal goal) {
    _goal = goal;
    return this;
  }

  GoalUpdateDtoBuilder withName(String name) {
    _name = name;
    return this;
  }

  GoalUpdateDtoBuilder withDescription(String desc) {
    _description = desc;
    return this;
  }

  GoalUpdateDtoBuilder withTimePeriod(TimePeriod tp) {
    _timePeriod = tp;
    return this;
  }

  GoalUpdateDtoBuilder withCategory(GoalCategoryType cat) {
    _category = cat;
    return this;
  }

  GoalUpdateDto build() => GoalUpdateDto(
    goal: _goal,
    name: _name,
    description: _description,
    timePeriod: _timePeriod,
    category: _category,
  );
}

class DeleteGoalDtoBuilder {
  Goal _goal = GoalBuilder().build();
  bool _deleteConnectedTasks = false;

  DeleteGoalDtoBuilder withGoal(Goal goal) {
    _goal = goal;
    return this;
  }

  DeleteGoalDtoBuilder withDeleteConnectedTasks({bool delete = true}) {
    _deleteConnectedTasks = delete;
    return this;
  }

  DeleteGoalDto build() => DeleteGoalDto(
    goal: _goal,
    deleteConnectedTasks: _deleteConnectedTasks,
  );
}

class LinkTaskToGoalDtoBuilder {
  String _goalId = 'test-goal-id';
  String _taskId = 'test-task-id';

  LinkTaskToGoalDtoBuilder withGoalId(String id) {
    _goalId = id;
    return this;
  }

  LinkTaskToGoalDtoBuilder withTaskId(String id) {
    _taskId = id;
    return this;
  }

  LinkTaskToGoalDto build() =>
      LinkTaskToGoalDto(goalId: _goalId, taskId: _taskId);
}

class JournalEntryCreationDtoBuilder {
  String _headline = 'New Entry';
  String _content = 'Journal content';
  TimePeriodType _timePeriodType = TimePeriodType.day;
  DateTime _timePeriodValue = DateTime(2025, 6, 15);
  String? _guidedJournalQuestionSetId;

  JournalEntryCreationDtoBuilder withHeadline(String headline) {
    _headline = headline;
    return this;
  }

  JournalEntryCreationDtoBuilder withContent(String content) {
    _content = content;
    return this;
  }

  JournalEntryCreationDtoBuilder withTimePeriodType(TimePeriodType type) {
    _timePeriodType = type;
    return this;
  }

  JournalEntryCreationDtoBuilder withTimePeriodValue(DateTime value) {
    _timePeriodValue = value;
    return this;
  }

  JournalEntryCreationDtoBuilder withGuidedJournalQuestionSetId(String? id) {
    _guidedJournalQuestionSetId = id;
    return this;
  }

  JournalEntryCreationDto build() => JournalEntryCreationDto(
    headline: _headline,
    content: _content,
    timePeriodType: _timePeriodType,
    timePeriodValue: _timePeriodValue,
    guidedJournalQuestionSetId: _guidedJournalQuestionSetId,
  );
}

class JournalEntryUpdateDtoBuilder {
  JournalEntry _entry = JournalEntryBuilder().build();
  String _headline = 'Updated Headline';
  String _content = 'Updated content';

  JournalEntryUpdateDtoBuilder withEntry(JournalEntry entry) {
    _entry = entry;
    return this;
  }

  JournalEntryUpdateDtoBuilder withHeadline(String headline) {
    _headline = headline;
    return this;
  }

  JournalEntryUpdateDtoBuilder withContent(String content) {
    _content = content;
    return this;
  }

  JournalEntryUpdateDto build() => JournalEntryUpdateDto(
    entry: _entry,
    headline: _headline,
    content: _content,
  );
}

class SoldierUpdateDtoBuilder {
  String _soldierId = 'test-soldier-id';
  String _name = 'Updated Soldier';

  SoldierUpdateDtoBuilder withSoldierId(String id) {
    _soldierId = id;
    return this;
  }

  SoldierUpdateDtoBuilder withName(String name) {
    _name = name;
    return this;
  }

  SoldierUpdateDto build() =>
      SoldierUpdateDto(soldierId: _soldierId, name: _name);
}

class ApplyStatsDtoBuilder {
  String _soldierId = 'test-soldier-id';
  SoldierClassType _soldierClass = SoldierClassType.knight;
  int _level = 1;
  int _armor = 5;
  int _strength = 5;
  int _intelligence = 5;
  int _speed = 5;
  int _luck = 5;
  int _vitality = 5;

  ApplyStatsDtoBuilder withSoldierId(String id) {
    _soldierId = id;
    return this;
  }

  ApplyStatsDtoBuilder withSoldierClass(SoldierClassType cls) {
    _soldierClass = cls;
    return this;
  }

  ApplyStatsDtoBuilder withLevel(int level) {
    _level = level;
    return this;
  }

  ApplyStatsDtoBuilder withArmor(int armor) {
    _armor = armor;
    return this;
  }

  ApplyStatsDtoBuilder withStrength(int strength) {
    _strength = strength;
    return this;
  }

  ApplyStatsDtoBuilder withIntelligence(int intel) {
    _intelligence = intel;
    return this;
  }

  ApplyStatsDtoBuilder withSpeed(int speed) {
    _speed = speed;
    return this;
  }

  ApplyStatsDtoBuilder withLuck(int luck) {
    _luck = luck;
    return this;
  }

  ApplyStatsDtoBuilder withVitality(int vitality) {
    _vitality = vitality;
    return this;
  }

  ApplyStatsDto build() => ApplyStatsDto(
    soldierId: _soldierId,
    soldierClass: _soldierClass,
    level: _level,
    armor: _armor,
    strength: _strength,
    intelligence: _intelligence,
    speed: _speed,
    luck: _luck,
    vitality: _vitality,
  );
}
