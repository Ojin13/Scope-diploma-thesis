import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/journal/retrospection_category.dart';

part 'guided_journal_question_set_dto.freezed.dart';
part 'guided_journal_question_set_dto.g.dart';

@freezed
abstract class GuidedJournalQuestionSetDto with _$GuidedJournalQuestionSetDto {
  const factory GuidedJournalQuestionSetDto({
    required String id,
    required String name,
    required List<String> questions,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    String? description,
    String? imagePath,
    List<String>? targetedTimePeriodTypes,
    @Default(false) bool isForPlanning,
    @Default(false) bool isForReflection,
    RetrospectionCategory? retrospectionCategory,
  }) = _GuidedJournalQuestionSetDto;

  factory GuidedJournalQuestionSetDto.fromJson(Map<String, Object?> json) =>
      _$GuidedJournalQuestionSetDtoFromJson(json);
}
