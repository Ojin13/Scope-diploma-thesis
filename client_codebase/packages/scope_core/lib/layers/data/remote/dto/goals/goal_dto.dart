import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';

part 'goal_dto.freezed.dart';
part 'goal_dto.g.dart';

@freezed
abstract class GoalDto with _$GoalDto {
  const factory GoalDto({
    required String id,
    required String name,
    required String description,
    required String timePeriodId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    required bool isCompleted,
    required DateTime started,
    GoalCategoryType? categoryType,
    DateTime? deadline,
    String? parentGoalId,
    String? premadeGoalId,
    String? imagePath,
    String? motivation,
    String? desiredOutcome,
    @Default(false) bool weeklyRetrospectionEnabled,
    @Default(false) bool monthlyRetrospectionEnabled,
    int? reflectionReminderMinuteOfDay,
    @Default(false) bool allowUnorderedCompletion,
    @Default(false) bool isContainer,
    @Default(false) bool isRootParent,

    @Default(0) int sortOrder,
    String? premadeDungeonId,
  }) = _GoalDto;

  factory GoalDto.fromJson(Map<String, Object?> json) =>
      _$GoalDtoFromJson(json);
}
