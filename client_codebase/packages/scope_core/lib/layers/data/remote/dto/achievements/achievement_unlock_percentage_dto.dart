import 'package:freezed_annotation/freezed_annotation.dart';

part 'achievement_unlock_percentage_dto.freezed.dart';
part 'achievement_unlock_percentage_dto.g.dart';

@freezed
abstract class AchievementUnlockPercentageDto
    with _$AchievementUnlockPercentageDto {
  const factory AchievementUnlockPercentageDto({
    required String achievementDefinitionId,
    required double unlockPercentage,
  }) = _AchievementUnlockPercentageDto;

  factory AchievementUnlockPercentageDto.fromJson(
    Map<String, Object?> json,
  ) => _$AchievementUnlockPercentageDtoFromJson(json);
}
