import 'package:freezed_annotation/freezed_annotation.dart';

part 'goal_habit_connector_dto.freezed.dart';
part 'goal_habit_connector_dto.g.dart';

@freezed
abstract class GoalHabitConnectorDto with _$GoalHabitConnectorDto {
  const factory GoalHabitConnectorDto({
    required String id,
    required String goalId,
    required String habitId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _GoalHabitConnectorDto;

  factory GoalHabitConnectorDto.fromJson(Map<String, Object?> json) =>
      _$GoalHabitConnectorDtoFromJson(json);
}
