import 'package:freezed_annotation/freezed_annotation.dart';

part 'premade_task_dto.freezed.dart';
part 'premade_task_dto.g.dart';

@freezed
abstract class PremadeTaskDto with _$PremadeTaskDto {
  const factory PremadeTaskDto({
    required String id,
    required String name,
    required String description,
    required String premadeGoalId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    String? parentPremadeTaskId,
    @Default(0) int sortOrder,
  }) = _PremadeTaskDto;

  factory PremadeTaskDto.fromJson(Map<String, Object?> json) =>
      _$PremadeTaskDtoFromJson(json);
}
