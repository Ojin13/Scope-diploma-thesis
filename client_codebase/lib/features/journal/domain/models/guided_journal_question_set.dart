import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/journal/retrospection_category.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'guided_journal_question_set.freezed.dart';

@freezed
abstract class GuidedJournalQuestionSet
    with _$GuidedJournalQuestionSet
    implements BaseModel {
  factory GuidedJournalQuestionSet({
    required String id,
    required String name,
    required List<String> questions,
    required bool isDeleted,

    // empty list means the set applies to all period types
    @Default([]) List<TimePeriodType> targetedTimePeriodTypes,
    @Default(false) bool isForPlanning,
    @Default(false) bool isForReflection,
    // null for non-reflection journals
    RetrospectionCategory? retrospectionCategory,
    String? description,
    String? imagePath,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _GuidedJournalQuestionSet;
  GuidedJournalQuestionSet._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory GuidedJournalQuestionSet.empty(String id) {
    return GuidedJournalQuestionSet(
      id: id,
      name: '',
      questions: const [],
      isDeleted: false,
    );
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}

extension GuidedJournalQuestionSetX on GuidedJournalQuestionSet {
  int get questionCount => questions.length;
}
