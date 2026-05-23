import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'premade_goal_guided_journal.freezed.dart';

@freezed
abstract class PremadeGoalGuidedJournal
    with _$PremadeGoalGuidedJournal
    implements BaseModel {
  factory PremadeGoalGuidedJournal({
    required String id,
    required String premadeGoalId,
    required String guidedJournalQuestionSetId,
    required bool isRequired,
    required bool isDeleted,

    DateTime? createdAt,
    DateTime? updatedAtUtc,

    GuidedJournalQuestionSet? questionSet,
  }) = _PremadeGoalGuidedJournal;
  PremadeGoalGuidedJournal._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory PremadeGoalGuidedJournal.empty(String id) {
    return PremadeGoalGuidedJournal(
      id: id,
      premadeGoalId: '',
      guidedJournalQuestionSetId: '',
      isRequired: false,
      isDeleted: false,
    );
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}
