part of 'guided_journal_entry_bloc.dart';

@freezed
sealed class GuidedJournalEntryBlocEvent with _$GuidedJournalEntryBlocEvent {
  const factory GuidedJournalEntryBlocEvent.updateAnswer(
    String answer,
    int questionIndex,
  ) = _UpdateAnswerEvent;

  const factory GuidedJournalEntryBlocEvent.nextQuestion() = _NextQuestionEvent;

  const factory GuidedJournalEntryBlocEvent.previousQuestion() =
      _PreviousQuestionEvent;

  const factory GuidedJournalEntryBlocEvent.saveEntry() = _SaveEntryEvent;

  const factory GuidedJournalEntryBlocEvent.loadExistingEntry(String entryId) =
      _LoadExistingEntryEvent;
}
