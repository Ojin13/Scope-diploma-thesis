import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_achievement_dto.freezed.dart';
part 'user_achievement_dto.g.dart';

@freezed
abstract class UserAchievementDto with _$UserAchievementDto {
  const factory UserAchievementDto({
    required String id,
    required String achievementDefinitionId,
    required DateTime achievedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _UserAchievementDto;

  factory UserAchievementDto.fromJson(Map<String, Object?> json) =>
      _$UserAchievementDtoFromJson(json);
}
