import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';

class HabitIntervalBuilder {
  String _id = 'test-interval-id';
  GoalIntervalType _goalIntervalType = GoalIntervalType.perDay;
  ShowHabitIntervalType _showHabitIntervalType = ShowHabitIntervalType.daily;
  String _showHabitOnDays = '1,2,3,4,5,6,7';
  double _completionGoal = 1;
  String _habitUnitId = 'test-habit-unit-id';
  String? _habitId = 'test-habit-id';
  String _goalUnitId = 'test-goal-unit-id';
  bool _isDeleted = false;
  bool _isGlobal = false;
  bool _isTemplate = false;
  DateTime _startDate = DateTime(2025, 6, 15);
  DateTime? _endDate;
  DateTime _createdAt = DateTime(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);

  HabitIntervalBuilder withId(String id) {
    _id = id;
    return this;
  }

  HabitIntervalBuilder withGoalIntervalType(GoalIntervalType type) {
    _goalIntervalType = type;
    return this;
  }

  HabitIntervalBuilder withShowHabitIntervalType(ShowHabitIntervalType type) {
    _showHabitIntervalType = type;
    return this;
  }

  HabitIntervalBuilder withShowHabitOnDays(String days) {
    _showHabitOnDays = days;
    return this;
  }

  HabitIntervalBuilder withCompletionGoal(double goal) {
    _completionGoal = goal;
    return this;
  }

  HabitIntervalBuilder withHabitUnitId(String id) {
    _habitUnitId = id;
    return this;
  }

  HabitIntervalBuilder withHabitId(String? id) {
    _habitId = id;
    return this;
  }

  HabitIntervalBuilder withGoalUnitId(String id) {
    _goalUnitId = id;
    return this;
  }

  HabitIntervalBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  HabitIntervalBuilder global() {
    _isGlobal = true;
    return this;
  }

  HabitIntervalBuilder asTemplate() {
    _isTemplate = true;
    return this;
  }

  HabitIntervalBuilder withStartDate(DateTime date) {
    _startDate = date;
    return this;
  }

  HabitIntervalBuilder withEndDate(DateTime date) {
    _endDate = date;
    return this;
  }

  HabitIntervalBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  HabitIntervalBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  HabitInterval build() => HabitInterval(
    id: _id,
    goalIntervalType: _goalIntervalType,
    showHabitIntervalType: _showHabitIntervalType,
    showHabitOnDays: _showHabitOnDays,
    completionGoal: _completionGoal,
    habitUnitId: _habitUnitId,
    habitId: _habitId,
    goalUnitId: _goalUnitId,
    isDeleted: _isDeleted,
    isGlobal: _isGlobal,
    isTemplate: _isTemplate,
    startDate: _startDate,
    endDate: _endDate,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
  );
}
