import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class JournalEntryCreationDto {
  JournalEntryCreationDto({
    required this.headline,
    required this.content,
    required this.timePeriodType,
    required this.timePeriodValue,
    this.purpose = JournalEntryPurpose.normalWrite,
    this.projectId,
    this.guidedJournalQuestionSetId,
    this.goalId,
  });
  final String headline;
  final String content;
  final TimePeriodType timePeriodType;
  final DateTime timePeriodValue;
  final JournalEntryPurpose purpose;
  final String? guidedJournalQuestionSetId;

  // null means the Personal project, which is virtual
  final String? projectId;

  // set when the entry is started from a goal prompt
  final String? goalId;
}
