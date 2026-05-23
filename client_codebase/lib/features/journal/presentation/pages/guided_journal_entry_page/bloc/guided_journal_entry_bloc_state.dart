part of 'guided_journal_entry_bloc.dart';

enum GuidedJournalEntryStatus { idle, loading, success, error }

@freezed
sealed class GuidedJournalEntryBlocState with _$GuidedJournalEntryBlocState {
  const factory GuidedJournalEntryBlocState({
    required GuidedJournalQuestionSet questionSet,
    required TimePeriod timePeriod,
    @Default(0) int currentQuestionIndex,
    @Default([]) List<String> answers,
    @Default(GuidedJournalEntryStatus.idle) GuidedJournalEntryStatus status,
    @Default(false) bool isEditMode,
    JournalEntry? existingEntry,

    // snapshot of answers from the loaded entry, used to detect edits
    @Default([]) List<String> originalAnswers,
    String? createdEntryId,
  }) = _GuidedJournalEntryBlocState;
  const GuidedJournalEntryBlocState._();

  // questions plus one summary step
  int get totalSteps => questionSet.questions.length + 1;

  String get currentQuestion =>
      currentQuestionIndex < questionSet.questions.length
      ? questionSet.questions[currentQuestionIndex]
      : '';

  String get currentAnswer => currentQuestionIndex < answers.length
      ? answers[currentQuestionIndex]
      : '';

  bool get isOnSummaryStep =>
      currentQuestionIndex == questionSet.questions.length;

  bool get isFirstQuestion => currentQuestionIndex == 0;

  bool get isLastQuestion =>
      currentQuestionIndex == questionSet.questions.length - 1;

  bool get canGoBack => !isFirstQuestion;

  bool get canGoNext {
    if (isOnSummaryStep) {
      return answers.every((answer) => answer.trim().isNotEmpty);
    }
    return currentAnswer.trim().isNotEmpty;
  }

  double get progress => (currentQuestionIndex + 1) / totalSteps;

  String get progressText => '${currentQuestionIndex + 1} of $totalSteps';

  bool get hasUnsavedChanges {
    if (!isEditMode) return true;
    if (answers.length != originalAnswers.length) return true;
    for (var i = 0; i < answers.length; i++) {
      if (answers[i] != originalAnswers[i]) return true;
    }
    return false;
  }
}
