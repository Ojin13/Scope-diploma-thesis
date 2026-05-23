// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaderboard_my_rank_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LeaderboardMyRankResponseDto _$LeaderboardMyRankResponseDtoFromJson(
  Map<String, dynamic> json,
) => _LeaderboardMyRankResponseDto(
  rank: (json['rank'] as num).toInt(),
  totalPlayers: (json['totalPlayers'] as num).toInt(),
);

Map<String, dynamic> _$LeaderboardMyRankResponseDtoToJson(
  _LeaderboardMyRankResponseDto instance,
) => <String, dynamic>{
  'rank': instance.rank,
  'totalPlayers': instance.totalPlayers,
};
