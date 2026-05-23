import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class JournalPeriodEntries {
  const JournalPeriodEntries({this.planEntry, this.retrospectionEntry});

  final JournalEntry? planEntry;
  final JournalEntry? retrospectionEntry;
}

extension JournalEntriesForPeriodX on List<JournalEntry> {
  JournalPeriodEntries forPeriod(DateTime date, TimePeriodType periodType) {
    JournalEntry? planEntry;
    JournalEntry? retrospectionEntry;

    for (final entry in this) {
      if (entry.timePeriod.timePeriodType != periodType) {
        continue;
      }
      if (!entry.timePeriod.timeValue.isInSamePeriodAs(date, periodType)) {
        continue;
      }

      if (entry.purpose == JournalEntryPurpose.plan) {
        planEntry = entry;
      } else if (entry.purpose == JournalEntryPurpose.retrospection) {
        retrospectionEntry = entry;
      }

      if (planEntry != null && retrospectionEntry != null) {
        break;
      }
    }

    return JournalPeriodEntries(
      planEntry: planEntry,
      retrospectionEntry: retrospectionEntry,
    );
  }
}
