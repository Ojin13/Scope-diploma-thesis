import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'premade_task.freezed.dart';

@freezed
abstract class PremadeTask with _$PremadeTask implements BaseModel {
  factory PremadeTask({
    required String id,
    required String name,
    required String description,
    required String premadeGoalId,
    required bool isDeleted,
    PremadeTask? parentPremadeTask,
    @Default([]) List<PremadeTask> subTasks,
    @Default(0) int sortOrder,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _PremadeTask;
  PremadeTask._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory PremadeTask.empty(String id) {
    return PremadeTask(
      id: id,
      name: '',
      description: '',
      premadeGoalId: '',
      isDeleted: false,
    );
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}
