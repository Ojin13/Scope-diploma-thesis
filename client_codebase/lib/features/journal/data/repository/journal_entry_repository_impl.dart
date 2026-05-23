import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/journal/data/data_source_factories/journal_entry_source_factory.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope_core/layers/data/local/daos/journal/journal_entry_dao.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: JournalEntryRepository)
class JournalEntryRepositoryImpl
    extends MultiSourceRepository<JournalEntry, JournalEntriesTableData>
    implements JournalEntryRepository {
  JournalEntryRepositoryImpl(
    JournalEntryDao journalEntryDao,
    this.timePeriodRepo,
  ) : _journalEntryDao = journalEntryDao,
      super(
        localDbDataSource: JournalEntrySourceFactory.createSource(
          journalEntryDao,
        ),
      );
  final JournalEntryDao _journalEntryDao;
  final TimePeriodRepository timePeriodRepo;

  @override
  Result<Stream<List<JournalEntry>>> getHydratedStream() {
    try {
      final entryStream = getStream().getValue();
      final timePeriodStream = timePeriodRepo.getStream().getValue();

      if (entryStream == null || timePeriodStream == null) {
        const msg =
            'Failed to fetch all necessary streams for journal entry hydration';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      final hydratedStream =
          CombineLatestStream.combine2<
            List<JournalEntry>,
            List<TimePeriod>,
            List<JournalEntry>
          >(
            entryStream,
            timePeriodStream,
            _hydrateEntries,
          );

      return Success(hydratedStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch hydrated stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  List<JournalEntry> _hydrateEntries(
    List<JournalEntry> entries,
    List<TimePeriod> timePeriods,
  ) {
    final timePeriodMap = <String, TimePeriod>{
      for (final timePeriod in timePeriods) timePeriod.id: timePeriod,
    };

    return entries.map((entry) {
      final timePeriod = timePeriodMap[entry.timePeriod.id];
      if (timePeriod != null) {
        return entry.copyWith(timePeriod: timePeriod);
      }
      return entry;
    }).toList();
  }

  @override
  Future<Result<JournalEntry>> saveFromRemote(JournalEntry entry) async {
    try {
      final dataSource = localDbDataSource;
      if (dataSource == null) {
        const msg = 'No local data source for journal entry upsert';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      final result = await dataSource.upsertFromRemote(entry);

      return switch (result) {
        Success() => Success(entry),
        Failure(:final message) => Failure(message),
      };
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to upsert journal entry from remote';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<bool>> existsWithPurpose({
    required String timePeriodId,
    required JournalEntryPurpose purpose,
  }) async {
    try {
      final userId = CurrentUserService.getCurrentUserOrThrow().uid;
      final exists = await _journalEntryDao.existsWithPurpose(
        timePeriodId: timePeriodId,
        purpose: purpose,
        userId: userId,
      );
      return Success(exists);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to check journal entry purpose existence';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> clearGoalIdForGoals(List<String> goalIds) async {
    try {
      await _journalEntryDao.clearGoalIdForGoals(goalIds);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to clear goalId on journal entries';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
