import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/models/premade_task.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';

import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class PremadeGoalBuilder {
  String _id = 'test-premade-goal-id';
  String _name = 'Test Premade Goal';
  String _description = 'Test premade goal description';
  int _difficulty = 3;

  TimePeriodType _timePeriodType = TimePeriodType.month;
  GoalCategoryType _categoryType = GoalCategoryType.fitness;
  bool _allowUnorderedCompletion = false;
  bool _isContainer = false;
  bool _isDeleted = false;
  int _numberOfUsers = 0;
  String? _bannerFilename;
  String? _imagePath;
  PremadeGoal? _parentPremadeGoal;
  List<PremadeGoal> _subGoals = [];
  List<PremadeTask> _connectedTasks = [];
  int _timePeriodOffset = 0;
  int _sortOrder = 0;
  DateTime _createdAt = DateTime(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);

  PremadeGoalBuilder withId(String id) {
    _id = id;
    return this;
  }

  PremadeGoalBuilder withName(String name) {
    _name = name;
    return this;
  }

  PremadeGoalBuilder withDescription(String description) {
    _description = description;
    return this;
  }

  PremadeGoalBuilder withDifficulty(int difficulty) {
    _difficulty = difficulty;
    return this;
  }

  PremadeGoalBuilder withTimePeriodType(TimePeriodType type) {
    _timePeriodType = type;
    return this;
  }

  PremadeGoalBuilder withCategoryType(GoalCategoryType categoryType) {
    _categoryType = categoryType;
    return this;
  }

  PremadeGoalBuilder withAllowUnorderedCompletion({required bool allow}) {
    _allowUnorderedCompletion = allow;
    return this;
  }

  PremadeGoalBuilder asContainer() {
    _isContainer = true;
    return this;
  }

  PremadeGoalBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  PremadeGoalBuilder withNumberOfUsers(int count) {
    _numberOfUsers = count;
    return this;
  }

  PremadeGoalBuilder withBannerFilename(String filename) {
    _bannerFilename = filename;
    return this;
  }

  PremadeGoalBuilder withImagePath(String? imagePath) {
    _imagePath = imagePath;
    return this;
  }

  PremadeGoalBuilder withParentPremadeGoal(PremadeGoal parent) {
    _parentPremadeGoal = parent;
    return this;
  }

  PremadeGoalBuilder withSubGoals(List<PremadeGoal> subGoals) {
    _subGoals = subGoals;
    return this;
  }

  PremadeGoalBuilder withConnectedTasks(List<PremadeTask> tasks) {
    _connectedTasks = tasks;
    return this;
  }

  PremadeGoalBuilder withTimePeriodOffset(int offset) {
    _timePeriodOffset = offset;
    return this;
  }

  PremadeGoalBuilder withSortOrder(int sortOrder) {
    _sortOrder = sortOrder;
    return this;
  }

  PremadeGoalBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  PremadeGoalBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  PremadeGoal build() => PremadeGoal(
    id: _id,
    name: _name,
    description: _description,
    difficulty: _difficulty,

    timePeriodType: _timePeriodType,
    categoryType: _categoryType,
    allowUnorderedCompletion: _allowUnorderedCompletion,
    isContainer: _isContainer,
    isDeleted: _isDeleted,
    numberOfUsers: _numberOfUsers,
    bannerFilename: _bannerFilename,
    imagePath: _imagePath,
    parentPremadeGoal: _parentPremadeGoal,
    subGoals: _subGoals,
    connectedTasks: _connectedTasks,
    timePeriodOffset: _timePeriodOffset,
    sortOrder: _sortOrder,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
  );
}
