import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'premade_goal_habit_connection.freezed.dart';

@freezed
abstract class PremadeGoalHabitConnection
    with _$PremadeGoalHabitConnection
    implements BaseModel {
  factory PremadeGoalHabitConnection({
    required String id,
    required String premadeGoalId,
    required String premadeHabitId,
    @Default(false) bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _PremadeGoalHabitConnection;
  PremadeGoalHabitConnection._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}
