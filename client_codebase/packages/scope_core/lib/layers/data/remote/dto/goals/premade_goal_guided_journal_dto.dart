import 'package:freezed_annotation/freezed_annotation.dart';

part 'premade_goal_guided_journal_dto.freezed.dart';
part 'premade_goal_guided_journal_dto.g.dart';

@freezed
abstract class PremadeGoalGuidedJournalDto with _$PremadeGoalGuidedJournalDto {
  const factory PremadeGoalGuidedJournalDto({
    required String id,
    required String premadeGoalId,
    required String guidedJournalQuestionSetId,
    required bool isRequired,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _PremadeGoalGuidedJournalDto;

  factory PremadeGoalGuidedJournalDto.fromJson(Map<String, Object?> json) =>
      _$PremadeGoalGuidedJournalDtoFromJson(json);
}
