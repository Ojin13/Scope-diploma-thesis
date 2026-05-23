part of 'all_journal_entries_bloc.dart';

@freezed
sealed class AllJournalEntriesBlocEvent with _$AllJournalEntriesBlocEvent {
  const factory AllJournalEntriesBlocEvent.watchEntries() = _WatchEntriesEvent;
  const factory AllJournalEntriesBlocEvent.watchGlobalQuestionSets() =
      _WatchGlobalQuestionSetsEvent;
  const factory AllJournalEntriesBlocEvent.deleteEntry(JournalEntry entry) =
      _DeleteEntryEvent;
  const factory AllJournalEntriesBlocEvent.undoDeletion(JournalEntry entry) =
      _UndoDeletionEvent;
  const factory AllJournalEntriesBlocEvent.analyzeEntryWithAi(
    JournalEntry entry,
  ) = _AnalyzeEntryWithAiEvent;
  const factory AllJournalEntriesBlocEvent.updateSearchQuery(String query) =
      _UpdateSearchQueryEvent;
  const factory AllJournalEntriesBlocEvent.updatePeriodTypeFilter(
    TimePeriodType? periodType,
  ) = _UpdatePeriodTypeFilterEvent;
  const factory AllJournalEntriesBlocEvent.updateEntryTypeFilter(
    JournalEntryTypeFilter filter,
  ) = _UpdateEntryTypeFilterEvent;
  const factory AllJournalEntriesBlocEvent.updateGoalFilter(
    JournalGoalFilter filter,
  ) = _UpdateGoalFilterEvent;
  const factory AllJournalEntriesBlocEvent.changeSortField(
    JournalSortField field,
  ) = _ChangeSortFieldEvent;
}
