import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/achievements/achievement_category.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'achievement_definition.freezed.dart';

@freezed
abstract class AchievementDefinition
    with _$AchievementDefinition
    implements BaseModel {
  factory AchievementDefinition({
    required String id,
    required String name,
    required String description,
    required String imagePath,
    required int expReward,
    required int goldReward,
    required bool isSecret,
    required AchievementCategory category,
    required bool isDeleted,
    String? groupId,
    @Default(0) int groupOrder,
    // hydrated by the repository
    @Default(false) bool isUnlocked,
    DateTime? unlockedAt,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _AchievementDefinition;
  AchievementDefinition._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}

extension AchievementDefinitionX on AchievementDefinition {
  // secret achievements stay hidden until first unlock
  bool get isRevealed => !isSecret || isUnlocked;
}
