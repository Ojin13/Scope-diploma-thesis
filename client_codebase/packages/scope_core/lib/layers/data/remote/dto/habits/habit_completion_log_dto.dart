import 'package:freezed_annotation/freezed_annotation.dart';

part 'habit_completion_log_dto.freezed.dart';
part 'habit_completion_log_dto.g.dart';

@freezed
abstract class HabitCompletionLogDto with _$HabitCompletionLogDto {
  const factory HabitCompletionLogDto({
    required String id,
    required String habitId,
    required String unitId,
    required String intervalId,
    required double logValue,
    required int gainedExperience,
    required int logPrice,
    required DateTime logTime,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    @Default(false) bool wonTimerBattle,
    int? gainedStrength,
    int? gainedIntelligence,
    int? gainedSocial,
    int? gainedVitality,
    int? gainedClarity,
    int? gainedCharisma,
    int? gainedWillpower,
    String? logNote,
  }) = _HabitCompletionLogDto;

  factory HabitCompletionLogDto.fromJson(Map<String, Object?> json) =>
      _$HabitCompletionLogDtoFromJson(json);
}
