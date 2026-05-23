import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

part 'leaderboard_entry.freezed.dart';

@freezed
abstract class LeaderboardEntry with _$LeaderboardEntry {
  const factory LeaderboardEntry({
    required String id,
    required String userName,
    required int rank,
    required int expAmount,
    required int level,
    required DateTime createdAt,
    AvatarClass? avatarClass,
    String? profilePictureFilename,
    @Default(0) int armor,
    @Default(0) int strength,
    @Default(0) int intelligence,
    @Default(0) int speed,
    @Default(0) int luck,
    @Default(0) int vitality,
  }) = _LeaderboardEntry;
}
