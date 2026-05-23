import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class JournalAiEligibility {
  static const int dailyAnalysisLimit = 3;

  static bool canAnalyzeEntry(
    JournalEntry entry,
    List<JournalEntry> siblingEntries,
  ) {
    if (entry.guidedJournalQuestionSetId != null) {
      return false;
    }
    if (entry.timePeriod.timePeriodType != TimePeriodType.day) {
      return false;
    }
    if (entry.aiAnalyzedAtUtc != null) {
      return false;
    }

    final analyzedSameDayCount = siblingEntries
        .where(
          (other) =>
              other.id != entry.id &&
              other.guidedJournalQuestionSetId == null &&
              other.timePeriod.timePeriodType == TimePeriodType.day &&
              other.aiAnalyzedAtUtc != null &&
              other.timePeriod.timeValue.isSameDay(entry.timePeriod.timeValue),
        )
        .length;

    return analyzedSameDayCount < dailyAnalysisLimit;
  }
}
