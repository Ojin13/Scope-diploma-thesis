part of 'arena_bloc.dart';

enum ArenaBlocPhase { loading, loaded, matchmaking, error, loadError }

@freezed
sealed class ArenaBlocState with _$ArenaBlocState {
  const factory ArenaBlocState({
    @Default(ArenaBlocPhase.loading) ArenaBlocPhase phase,
    @Default(0) int availableCharges,
    @Default(0) int totalCharges,
    @Default(false) bool hasJournalEntryToday,
    @Default(false) bool canBuyEntry,
    @Default([]) List<ArenaFightHistoryEntry> fightHistory,
    @Default(false) bool isFightHistoryLoading,
    String? errorMessage,
  }) = _ArenaBlocState;
}
