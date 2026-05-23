import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

part 'leaderboard_entry_dto.freezed.dart';
part 'leaderboard_entry_dto.g.dart';

@freezed
abstract class LeaderboardEntryDto with _$LeaderboardEntryDto {
  const factory LeaderboardEntryDto({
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
  }) = _LeaderboardEntryDto;

  factory LeaderboardEntryDto.fromJson(Map<String, Object?> json) =>
      _$LeaderboardEntryDtoFromJson(json);
}
