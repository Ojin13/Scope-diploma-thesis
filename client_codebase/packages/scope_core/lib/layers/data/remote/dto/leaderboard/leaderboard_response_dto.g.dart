// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaderboard_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LeaderboardResponseDto _$LeaderboardResponseDtoFromJson(
  Map<String, dynamic> json,
) => _LeaderboardResponseDto(
  entries: (json['entries'] as List<dynamic>)
      .map((e) => LeaderboardEntryDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalCount: (json['totalCount'] as num).toInt(),
);

Map<String, dynamic> _$LeaderboardResponseDtoToJson(
  _LeaderboardResponseDto instance,
) => <String, dynamic>{
  'entries': instance.entries,
  'totalCount': instance.totalCount,
};
