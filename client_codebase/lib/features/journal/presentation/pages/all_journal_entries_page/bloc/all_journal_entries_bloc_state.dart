part of 'all_journal_entries_bloc.dart';

enum AllJournalEntriesBlocStatus { loading, loaded, error }

@freezed
sealed class AllJournalEntriesBlocState with _$AllJournalEntriesBlocState {
  const factory AllJournalEntriesBlocState({
    @Default(AllJournalEntriesBlocStatus.loading)
    AllJournalEntriesBlocStatus blocStatus,

    // raw stream output before filtering
    @Default([]) List<JournalEntry> allEntries,
    // after filters and sort
    @Default([]) List<JournalEntry> entries,
    @Default([]) List<String> analyzingEntryIds,
    @Default('') String searchQuery,
    // null means all period types
    TimePeriodType? selectedPeriodType,
    @Default(JournalEntryTypeFilter.all) JournalEntryTypeFilter entryTypeFilter,
    @Default(JournalGoalFilter.all) JournalGoalFilter goalFilter,
    @Default(JournalSortField.date) JournalSortField sortField,
    // question sets not tied to any premade goal
    @Default([]) List<GuidedJournalQuestionSet> globalQuestionSets,
  }) = _AllJournalEntriesBlocState;
}
