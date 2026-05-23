part of 'create_journal_entry_bloc.dart';

@freezed
sealed class CreateJournalEntryBlocEvent with _$CreateJournalEntryBlocEvent {
  const factory CreateJournalEntryBlocEvent.createEntry({
    required String headline,
    required String content,
    required TimePeriod timePeriod,
    @Default(JournalEntryPurpose.normalWrite) JournalEntryPurpose purpose,
    String? goalId,
  }) = _CreateEntryEvent;

  const factory CreateJournalEntryBlocEvent.watchTaskSuggestions({
    required TimePeriod timePeriod,
  }) = _WatchTaskSuggestionsEvent;

  const factory CreateJournalEntryBlocEvent.watchHabitStatistics({
    required TimePeriod timePeriod,
  }) = _WatchHabitStatisticsEvent;
}
