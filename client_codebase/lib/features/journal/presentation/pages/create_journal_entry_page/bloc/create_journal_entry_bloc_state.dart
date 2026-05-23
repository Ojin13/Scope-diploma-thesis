part of 'create_journal_entry_bloc.dart';

enum CreateJournalEntryStatus { idle, saving, success, error }

@freezed
sealed class CreateJournalEntryBlocState with _$CreateJournalEntryBlocState {
  const factory CreateJournalEntryBlocState({
    @Default(CreateJournalEntryStatus.idle) CreateJournalEntryStatus status,
    @Default([]) List<Task> suggestedTasks,
    @Default([]) List<HabitCompletionStatistics> habitStatistics,
    String? createdEntryId,
  }) = _CreateJournalEntryBlocState;
}
