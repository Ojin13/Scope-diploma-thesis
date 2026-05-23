part of 'user_rank_cubit.dart';

enum UserRankStatus { initial, loading, loaded, error }

@freezed
abstract class UserRankState with _$UserRankState {
  const factory UserRankState({
    @Default(UserRankStatus.initial) UserRankStatus status,
    int? rank,
    int? totalPlayers,
  }) = _UserRankState;
}
