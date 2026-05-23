import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'task_goal_connection.freezed.dart';

@freezed
abstract class TaskGoalConnection
    with _$TaskGoalConnection
    implements BaseModel {
  factory TaskGoalConnection({
    required String id,
    required String goalId,
    required String taskId,
    @Default(false) bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _TaskGoalConnection;
  TaskGoalConnection._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}
