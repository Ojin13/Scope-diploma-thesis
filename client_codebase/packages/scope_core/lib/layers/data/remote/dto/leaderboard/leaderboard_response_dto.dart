import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/remote/dto/leaderboard/leaderboard_entry_dto.dart';

part 'leaderboard_response_dto.freezed.dart';
part 'leaderboard_response_dto.g.dart';

@freezed
abstract class LeaderboardResponseDto with _$LeaderboardResponseDto {
  const factory LeaderboardResponseDto({
    required List<LeaderboardEntryDto> entries,
    required int totalCount,
  }) = _LeaderboardResponseDto;

  factory LeaderboardResponseDto.fromJson(Map<String, Object?> json) =>
      _$LeaderboardResponseDtoFromJson(json);
}
