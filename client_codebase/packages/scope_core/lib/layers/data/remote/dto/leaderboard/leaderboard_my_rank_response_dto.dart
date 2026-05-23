import 'package:freezed_annotation/freezed_annotation.dart';

part 'leaderboard_my_rank_response_dto.freezed.dart';
part 'leaderboard_my_rank_response_dto.g.dart';

@freezed
abstract class LeaderboardMyRankResponseDto
    with _$LeaderboardMyRankResponseDto {
  const factory LeaderboardMyRankResponseDto({
    required int rank,
    required int totalPlayers,
  }) = _LeaderboardMyRankResponseDto;

  factory LeaderboardMyRankResponseDto.fromJson(Map<String, Object?> json) =>
      _$LeaderboardMyRankResponseDtoFromJson(json);
}
