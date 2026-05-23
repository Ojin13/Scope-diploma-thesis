import 'package:freezed_annotation/freezed_annotation.dart';

part 'premade_goal_habit_connector_dto.freezed.dart';
part 'premade_goal_habit_connector_dto.g.dart';

@freezed
abstract class PremadeGoalHabitConnectorDto
    with _$PremadeGoalHabitConnectorDto {
  const factory PremadeGoalHabitConnectorDto({
    required String id,
    required String premadeGoalId,
    required String premadeHabitId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _PremadeGoalHabitConnectorDto;

  factory PremadeGoalHabitConnectorDto.fromJson(Map<String, Object?> json) =>
      _$PremadeGoalHabitConnectorDtoFromJson(json);
}
