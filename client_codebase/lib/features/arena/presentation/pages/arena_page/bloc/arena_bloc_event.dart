part of 'arena_bloc.dart';

@freezed
sealed class ArenaBlocEvent with _$ArenaBlocEvent {
  const factory ArenaBlocEvent.started() = _StartedEvent;
  const factory ArenaBlocEvent.fightRequested() = _FightRequestedEvent;
  const factory ArenaBlocEvent.returnedFromBattle({
    required bool isVictory,
  }) = _ReturnedFromBattleEvent;
  const factory ArenaBlocEvent.buyEntryRequested() = _BuyEntryRequestedEvent;
}
