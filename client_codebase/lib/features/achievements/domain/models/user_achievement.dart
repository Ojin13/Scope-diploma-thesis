import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'user_achievement.freezed.dart';

@freezed
abstract class UserAchievement with _$UserAchievement implements BaseModel {
  factory UserAchievement({
    required String id,
    required String achievementDefinitionId,
    required DateTime achievedAt,
    required bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _UserAchievement;
  UserAchievement._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
