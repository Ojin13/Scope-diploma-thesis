import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/scope_core.dart';

abstract class JournalEntryRepository extends BaseRepository<JournalEntry> {
  // time period relationships hydrated
  Result<Stream<List<JournalEntry>>> getHydratedStream();

  // writes server data without flipping needsSync
  Future<Result<JournalEntry>> saveFromRemote(JournalEntry entry);

  // keeps entries but unlinks them from deleted goals
  Future<Result<void>> clearGoalIdForGoals(List<String> goalIds);

  Future<Result<bool>> existsWithPurpose({
    required String timePeriodId,
    required JournalEntryPurpose purpose,
  });
}
