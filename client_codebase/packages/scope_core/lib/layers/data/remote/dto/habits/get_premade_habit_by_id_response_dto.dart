import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_interval_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_unit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/premade_habit_dto.dart';

part 'get_premade_habit_by_id_response_dto.freezed.dart';
part 'get_premade_habit_by_id_response_dto.g.dart';

@freezed
abstract class GetPremadeHabitByIdResponseDto
    with _$GetPremadeHabitByIdResponseDto {
  const factory GetPremadeHabitByIdResponseDto({
    required PremadeHabitDto premadeHabit,
    required HabitUnitDto unit,
    required HabitIntervalDto interval,
  }) = _GetPremadeHabitByIdResponseDto;

  factory GetPremadeHabitByIdResponseDto.fromJson(Map<String, Object?> json) =>
      _$GetPremadeHabitByIdResponseDtoFromJson(json);
}
