part of 'leaderboard_bloc.dart';

@freezed
sealed class LeaderboardBlocEvent with _$LeaderboardBlocEvent {
  const factory LeaderboardBlocEvent.started() = _Started;
  const factory LeaderboardBlocEvent.nextPage() = _NextPage;
  const factory LeaderboardBlocEvent.previousPage() = _PreviousPage;
  const factory LeaderboardBlocEvent.jumpToTop() = _JumpToTop;
  const factory LeaderboardBlocEvent.jumpToMe() = _JumpToMe;
}
