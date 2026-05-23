import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/features/leaderboard/domain/models/leaderboard_entry.dart';
import 'package:scope/features/leaderboard/domain/services/leaderboard_facade.dart';
import 'package:scope_core/utils/result.dart';

part 'leaderboard_bloc.freezed.dart';
part 'leaderboard_bloc_event.dart';
part 'leaderboard_bloc_state.dart';

const _pageSize = 20;

@injectable
class LeaderboardBloc extends Bloc<LeaderboardBlocEvent, LeaderboardBlocState> {
  LeaderboardBloc(this._facade) : super(const LeaderboardBlocState()) {
    on<LeaderboardBlocEvent>(_onEvent);
  }

  final LeaderboardFacade _facade;

  Future<void> _onEvent(
    LeaderboardBlocEvent event,
    Emitter<LeaderboardBlocState> emit,
  ) async {
    switch (event) {
      case _Started():
        await _onStarted(emit);
      case _NextPage():
        await _onNextPage(emit);
      case _PreviousPage():
        await _onPreviousPage(emit);
      case _JumpToTop():
        await _loadPage(emit, offset: 0);
      case _JumpToMe():
        await _onJumpToMe(emit);
    }
  }

  Future<void> _onStarted(Emitter<LeaderboardBlocState> emit) async {
    emit(state.copyWith(blocStatus: LeaderboardBlocStatus.loading));

    final rankResult = await _facade.getMyRank();

    switch (rankResult) {
      case Success(:final value):
        final userRank = value.rank;
        final initialOffset = max(0, ((userRank - 1) ~/ _pageSize) * _pageSize);
        await _loadPage(emit, offset: initialOffset, userRank: userRank);

      case Failure():
        emit(state.copyWith(blocStatus: LeaderboardBlocStatus.error));
    }
  }

  Future<void> _onNextPage(Emitter<LeaderboardBlocState> emit) async {
    if (!state.hasNextPage) {
      return;
    }
    await _loadPage(emit, offset: state.currentPageOffset + _pageSize);
  }

  Future<void> _onPreviousPage(Emitter<LeaderboardBlocState> emit) async {
    if (!state.hasPreviousPage) {
      return;
    }
    final newOffset = max(0, state.currentPageOffset - _pageSize);
    await _loadPage(emit, offset: newOffset);
  }

  Future<void> _onJumpToMe(Emitter<LeaderboardBlocState> emit) async {
    final userRank = state.currentUserRank;
    if (userRank == null) {
      return;
    }
    final offset = max(0, ((userRank - 1) ~/ _pageSize) * _pageSize);
    await _loadPage(emit, offset: offset);
  }

  Future<void> _loadPage(
    Emitter<LeaderboardBlocState> emit, {
    required int offset,
    int? userRank,
  }) async {
    emit(state.copyWith(blocStatus: LeaderboardBlocStatus.loading));

    final result = await _facade.getLeaderboardPage(
      offset: offset,
      limit: _pageSize,
    );

    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            blocStatus: LeaderboardBlocStatus.loaded,
            entries: value.entries,
            currentPageOffset: offset,
            totalCount: value.totalCount,
            currentUserRank: userRank ?? state.currentUserRank,
          ),
        );
      case Failure():
        emit(state.copyWith(blocStatus: LeaderboardBlocStatus.error));
    }
  }
}
