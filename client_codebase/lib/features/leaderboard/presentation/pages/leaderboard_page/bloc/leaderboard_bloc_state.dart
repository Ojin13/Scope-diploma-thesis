part of 'leaderboard_bloc.dart';

enum LeaderboardBlocStatus { initial, loading, loaded, error }

@freezed
abstract class LeaderboardBlocState with _$LeaderboardBlocState {
  const factory LeaderboardBlocState({
    @Default(LeaderboardBlocStatus.initial) LeaderboardBlocStatus blocStatus,
    @Default([]) List<LeaderboardEntry> entries,
    @Default(0) int currentPageOffset,
    @Default(0) int totalCount,
    int? currentUserRank,
  }) = _LeaderboardBlocState;

  const LeaderboardBlocState._();

  bool get hasNextPage => currentPageOffset + entries.length < totalCount;
  bool get hasPreviousPage => currentPageOffset > 0;
  bool get isOnFirstPage => currentPageOffset == 0;

  int get currentPage => (currentPageOffset ~/ _pageSize) + 1;
  int get totalPages =>
      totalCount <= 0 ? 1 : ((totalCount - 1) ~/ _pageSize) + 1;

  bool get isCurrentUserVisible {
    if (currentUserRank == null) {
      return false;
    }
    final rankIndex = currentUserRank! - 1;
    return rankIndex >= currentPageOffset &&
        rankIndex < currentPageOffset + entries.length;
  }
}
