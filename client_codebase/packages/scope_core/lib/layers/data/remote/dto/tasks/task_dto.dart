import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';

part 'task_dto.freezed.dart';
part 'task_dto.g.dart';

@freezed
abstract class TaskDto with _$TaskDto {
  const factory TaskDto({
    required String id,
    required String name,
    required String description,
    required bool isCompleted,
    required String timePeriodId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    TaskPriorityType? priority,
    int? difficulty,
    String? parentTaskId,
    String? projectId,

    // Set when the task was cloned from a premade template. Cleared
    // server-side (FK SetNull) when that template goes away.
    String? premadeTaskId,
    @Default(0) int sortOrder,
  }) = _TaskDto;

  factory TaskDto.fromJson(Map<String, Object?> json) =>
      _$TaskDtoFromJson(json);
}
