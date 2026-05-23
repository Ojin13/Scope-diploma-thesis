import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'goal_habit_connection.freezed.dart';

@freezed
abstract class GoalHabitConnection
    with _$GoalHabitConnection
    implements BaseModel {
  factory GoalHabitConnection({
    required String id,
    required String goalId,
    required String habitId,
    @Default(false) bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _GoalHabitConnection;
  GoalHabitConnection._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}
