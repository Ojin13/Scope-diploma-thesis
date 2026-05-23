import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/leaderboard/domain/models/leaderboard_entry.dart';

part 'leaderboard_page_result.freezed.dart';

@freezed
abstract class LeaderboardPageResult with _$LeaderboardPageResult {
  const factory LeaderboardPageResult({
    required List<LeaderboardEntry> entries,
    required int totalCount,
  }) = _LeaderboardPageResult;
}
