import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';

import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

part 'premade_goal_dto.freezed.dart';
part 'premade_goal_dto.g.dart';

@freezed
abstract class PremadeGoalDto with _$PremadeGoalDto {
  const factory PremadeGoalDto({
    required String id,
    required String name,
    required String description,
    required int difficulty,
    required GoalCategoryType categoryType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,

    @Default(TimePeriodType.month) TimePeriodType timePeriodType,
    @Default(false) bool allowUnorderedCompletion,
    @Default(0) int numberOfUsers,
    String? bannerFilename,
    String? imagePath,
    String? parentPremadeGoalId,
    @Default(false) bool isContainer,
    @Default(0) int timePeriodOffset,
    @Default(0) int sortOrder,
    String? premadeDungeonId,
  }) = _PremadeGoalDto;

  factory PremadeGoalDto.fromJson(Map<String, Object?> json) =>
      _$PremadeGoalDtoFromJson(json);
}
