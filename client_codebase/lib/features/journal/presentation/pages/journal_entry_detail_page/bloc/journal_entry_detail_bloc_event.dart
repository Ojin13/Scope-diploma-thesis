part of 'journal_entry_detail_bloc.dart';

@freezed
sealed class JournalEntryDetailBlocEvent with _$JournalEntryDetailBlocEvent {
  const factory JournalEntryDetailBlocEvent.loadEntry(String entryId) =
      _LoadEntryEvent;
  const factory JournalEntryDetailBlocEvent.watchSiblingEntries() =
      _WatchSiblingEntriesEvent;
  const factory JournalEntryDetailBlocEvent.toggleEditMode() =
      _ToggleEditModeEvent;
  const factory JournalEntryDetailBlocEvent.saveEdit({
    required String headline,
    required String content,
  }) = _SaveEditEvent;
  const factory JournalEntryDetailBlocEvent.analyzeWithAi() =
      _AnalyzeWithAiEvent;
  const factory JournalEntryDetailBlocEvent.deleteEntry() = _DeleteEntryEvent;
}
