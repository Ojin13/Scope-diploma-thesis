import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_goal_connector_dto.freezed.dart';
part 'task_goal_connector_dto.g.dart';

@freezed
abstract class TaskGoalConnectorDto with _$TaskGoalConnectorDto {
  const factory TaskGoalConnectorDto({
    required String id,
    required String goalId,
    required String taskId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _TaskGoalConnectorDto;

  factory TaskGoalConnectorDto.fromJson(Map<String, Object?> json) =>
      _$TaskGoalConnectorDtoFromJson(json);
}
