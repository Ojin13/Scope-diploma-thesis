part of 'journal_entry_detail_bloc.dart';

enum JournalEntryDetailStatus { loading, loaded, error, saving, deleted }

@freezed
sealed class JournalEntryDetailBlocState with _$JournalEntryDetailBlocState {
  const factory JournalEntryDetailBlocState({
    @Default(JournalEntryDetailStatus.loading) JournalEntryDetailStatus status,
    JournalEntry? entry,
    Goal? linkedGoal,
    @Default(false) bool isEditing,
    @Default(false) bool isAnalyzing,
    @Default([]) List<JournalEntry> siblingEntries,
  }) = _JournalEntryDetailBlocState;
}
