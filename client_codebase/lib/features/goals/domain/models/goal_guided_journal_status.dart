import 'package:freezed_annotation/freezed_annotation.dart';

part 'goal_guided_journal_status.freezed.dart';

// computed during goal hydration, not persisted
@freezed
abstract class GoalGuidedJournalStatus with _$GoalGuidedJournalStatus {
  const factory GoalGuidedJournalStatus({
    required String guidedJournalQuestionSetId,
    required String questionSetName,
    required bool isRequired,
    required bool isCompleted,
    String? journalEntryId,
  }) = _GoalGuidedJournalStatus;
}
