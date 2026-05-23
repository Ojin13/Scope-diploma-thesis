import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/features/leaderboard/domain/services/leaderboard_facade.dart';
import 'package:scope_core/utils/result.dart';

part 'user_rank_cubit.freezed.dart';
part 'user_rank_state.dart';

@singleton
class UserRankCubit extends Cubit<UserRankState> {
  UserRankCubit(this._facade) : super(const UserRankState());

  final LeaderboardFacade _facade;

  Future<void> loadRank() async {
    emit(state.copyWith(status: UserRankStatus.loading));

    final result = await _facade.getMyRank();

    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            status: UserRankStatus.loaded,
            rank: value.rank,
            totalPlayers: value.totalPlayers,
          ),
        );
      case Failure():
        emit(state.copyWith(status: UserRankStatus.error));
    }
  }

  void reset() {
    emit(const UserRankState());
  }
}
