import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/goal_guided_journal_status.dart';
import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';

import 'package:scope_core/layers/domain/models/time_period/time_period.dart';

import 'time_period_builder.dart';

class GoalBuilder {
  String _id = 'test-goal-id';
  String _name = 'Test Goal';
  String _description = 'Test goal description';
  TimePeriod _timePeriod = TimePeriodBuilder().build();
  GoalCategoryType? _categoryType = GoalCategoryType.fitness;

  bool _isCompleted = false;
  bool _isDeleted = false;
  DateTime _started = DateTime(2025, 6, 15);
  bool _allowUnorderedCompletion = false;
  bool _isContainer = false;
  bool _isRootParent = false;
  String? _motivation;
  String? _desiredOutcome;
  bool _weeklyRetrospectionEnabled = false;
  bool _monthlyRetrospectionEnabled = false;
  int? _reflectionReminderMinuteOfDay;
  DateTime? _deadline;
  String? _imagePath;
  Goal? _parentGoal;
  List<Goal> _subGoals = [];
  List<Task> _connectedTasks = [];
  List<Infocard> _connectedInfocards = [];
  List<Habit> _connectedHabits = [];
  List<GoalGuidedJournalStatus> _connectedGuidedJournals = [];
  String? _premadeGoalId;
  int _sortOrder = 0;
  DateTime _createdAt = DateTime(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);

  GoalBuilder withId(String id) {
    _id = id;
    return this;
  }

  GoalBuilder withName(String name) {
    _name = name;
    return this;
  }

  GoalBuilder withDescription(String description) {
    _description = description;
    return this;
  }

  GoalBuilder withTimePeriod(TimePeriod timePeriod) {
    _timePeriod = timePeriod;
    return this;
  }

  GoalBuilder withCategoryType(GoalCategoryType categoryType) {
    _categoryType = categoryType;
    return this;
  }

  GoalBuilder withDeadline(DateTime deadline) {
    _deadline = deadline;
    return this;
  }

  GoalBuilder withoutDeadline() {
    _deadline = null;
    return this;
  }

  GoalBuilder completed() {
    _isCompleted = true;
    return this;
  }

  GoalBuilder withIsCompleted({required bool isCompleted}) {
    _isCompleted = isCompleted;
    return this;
  }

  GoalBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  GoalBuilder withStarted(DateTime started) {
    _started = started;
    return this;
  }

  GoalBuilder withAllowUnorderedCompletion({required bool allow}) {
    _allowUnorderedCompletion = allow;
    return this;
  }

  GoalBuilder asContainer() {
    _isContainer = true;
    return this;
  }

  GoalBuilder asRootParent() {
    _isRootParent = true;
    return this;
  }

  GoalBuilder withMotivation(String? motivation) {
    _motivation = motivation;
    return this;
  }

  GoalBuilder withDesiredOutcome(String? desiredOutcome) {
    _desiredOutcome = desiredOutcome;
    return this;
  }

  GoalBuilder withWeeklyRetrospectionEnabled({required bool enabled}) {
    _weeklyRetrospectionEnabled = enabled;
    return this;
  }

  GoalBuilder withMonthlyRetrospectionEnabled({required bool enabled}) {
    _monthlyRetrospectionEnabled = enabled;
    return this;
  }

  GoalBuilder withReflectionReminderMinuteOfDay(int? minuteOfDay) {
    _reflectionReminderMinuteOfDay = minuteOfDay;
    return this;
  }

  GoalBuilder withoutCategory() {
    _categoryType = null;
    return this;
  }

  GoalBuilder withParentGoal(Goal parent) {
    _parentGoal = parent;
    return this;
  }

  GoalBuilder withSubGoals(List<Goal> subGoals) {
    _subGoals = subGoals;
    return this;
  }

  GoalBuilder withConnectedTasks(List<Task> tasks) {
    _connectedTasks = tasks;
    return this;
  }

  GoalBuilder withConnectedInfocards(List<Infocard> infocards) {
    _connectedInfocards = infocards;
    return this;
  }

  GoalBuilder withConnectedHabits(List<Habit> habits) {
    _connectedHabits = habits;
    return this;
  }

  GoalBuilder withConnectedGuidedJournals(
    List<GoalGuidedJournalStatus> journals,
  ) {
    _connectedGuidedJournals = journals;
    return this;
  }

  GoalBuilder withPremadeGoalId(String? id) {
    _premadeGoalId = id;
    return this;
  }

  GoalBuilder withSortOrder(int sortOrder) {
    _sortOrder = sortOrder;
    return this;
  }

  GoalBuilder withImagePath(String? imagePath) {
    _imagePath = imagePath;
    return this;
  }

  GoalBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  GoalBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  Goal build() => Goal(
    id: _id,
    name: _name,
    description: _description,
    timePeriod: _timePeriod,
    categoryType: _categoryType,
    isCompleted: _isCompleted,
    isDeleted: _isDeleted,
    started: _started,
    allowUnorderedCompletion: _allowUnorderedCompletion,
    isContainer: _isContainer,
    isRootParent: _isRootParent,
    motivation: _motivation,
    desiredOutcome: _desiredOutcome,
    weeklyRetrospectionEnabled: _weeklyRetrospectionEnabled,
    monthlyRetrospectionEnabled: _monthlyRetrospectionEnabled,
    reflectionReminderMinuteOfDay: _reflectionReminderMinuteOfDay,
    premadeGoalId: _premadeGoalId,
    deadline: _deadline,
    imagePath: _imagePath,
    parentGoal: _parentGoal,
    subGoals: _subGoals,
    connectedTasks: _connectedTasks,
    connectedInfocards: _connectedInfocards,
    connectedHabits: _connectedHabits,
    connectedGuidedJournals: _connectedGuidedJournals,
    sortOrder: _sortOrder,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
  );
}
