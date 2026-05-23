import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/arena/domain/models/arena_fight_history_entry.dart';
import 'package:scope/features/arena/domain/services/arena_facade.dart';
import 'package:scope/features/arena/domain/services/arena_opponent_holder.dart';
import 'package:scope/features/arena/domain/usecases/get_arena_charges_usecase.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope_core/utils/result.dart';

part 'arena_bloc.freezed.dart';
part 'arena_bloc_event.dart';
part 'arena_bloc_state.dart';

@injectable
class ArenaBloc extends Bloc<ArenaBlocEvent, ArenaBlocState> {
  ArenaBloc(this._facade, this._opponentHolder, this._snackbarService)
    : super(const ArenaBlocState()) {
    on<ArenaBlocEvent>(_onEvent);
  }

  final ArenaFacade _facade;
  final ArenaOpponentHolder _opponentHolder;
  final SnackBarService _snackbarService;

  // set after matchmake so the page can navigate
  UserEquipmentProfile? matchedOpponent;

  Future<void> _onEvent(
    ArenaBlocEvent event,
    Emitter<ArenaBlocState> emit,
  ) async {
    switch (event) {
      case _StartedEvent():
        await _onStarted(emit);
      case _FightRequestedEvent():
        await _onFightRequested(emit);
      case _ReturnedFromBattleEvent(:final isVictory):
        await _onReturnedFromBattle(isVictory, emit);
      case _BuyEntryRequestedEvent():
        await _onBuyEntryRequested(emit);
    }
  }

  Future<void> _onStarted(Emitter<ArenaBlocState> emit) async {
    emit(state.copyWith(phase: ArenaBlocPhase.loading));

    final result = await _facade.getArenaCharges();

    switch (result) {
      case Success(:final value):
        emit(_mapChargesResult(value));
      case Failure(:final message):
        emit(
          state.copyWith(
            phase: ArenaBlocPhase.loadError,
            errorMessage: message,
          ),
        );
        return;
    }

    await _loadFightHistory(emit);
  }

  Future<void> _loadFightHistory(Emitter<ArenaBlocState> emit) async {
    emit(state.copyWith(isFightHistoryLoading: true));

    final result = await _facade.getArenaFightHistory();

    switch (result) {
      case Success(:final value):
        emit(state.copyWith(fightHistory: value, isFightHistoryLoading: false));
      case Failure():
        emit(state.copyWith(isFightHistoryLoading: false));
    }
  }

  Future<void> _onFightRequested(Emitter<ArenaBlocState> emit) async {
    if (state.availableCharges <= 0) {
      return;
    }

    emit(state.copyWith(phase: ArenaBlocPhase.matchmaking));

    final result = await _facade.matchmakeArenaOpponent();

    switch (result) {
      case Success(:final value):
        _opponentHolder.opponent = value;
        matchedOpponent = value;

        emit(
          state.copyWith(
            phase: ArenaBlocPhase.loaded,
            availableCharges: max(0, state.availableCharges - 1),
          ),
        );
      case Failure(:final message):
        emit(
          state.copyWith(
            phase: ArenaBlocPhase.error,
            errorMessage: message,
          ),
        );
    }
  }

  Future<void> _onReturnedFromBattle(
    bool isVictory,
    Emitter<ArenaBlocState> emit,
  ) async {
    final result = await _facade.getArenaCharges();
    switch (result) {
      case Success(:final value):
        emit(_mapChargesResult(value));
      case Failure():
        break;
    }

    await _loadFightHistory(emit);
  }

  Future<void> _onBuyEntryRequested(Emitter<ArenaBlocState> emit) async {
    final result = await _facade.buyArenaEntry();

    switch (result) {
      case Success():
        _snackbarService.showSnackBar(
          message: 'Arena entry purchased!',
          type: SnackBarType.success,
        );
        final chargesResult = await _facade.getArenaCharges();
        switch (chargesResult) {
          case Success(:final value):
            emit(_mapChargesResult(value));
          case Failure():
            break;
        }
      case Failure():
        _snackbarService.showSnackBar(
          message: 'Not enough gold to buy arena entry.',
          type: SnackBarType.error,
          tryAgainCallback: () => add(const ArenaBlocEvent.buyEntryRequested()),
        );
    }
  }

  ArenaBlocState _mapChargesResult(ArenaChargesResult value) {
    return state.copyWith(
      phase: ArenaBlocPhase.loaded,
      availableCharges: value.availableCharges,
      totalCharges: value.totalCharges,
      hasJournalEntryToday: value.hasJournalEntryToday,
      canBuyEntry: value.freeChargesExhausted,
    );
  }
}
