import 'package:injectable/injectable.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/data/remote/dto/journal/analyze_journal_entry_stats_request_dto.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class AnalyzeJournalEntryStatsUseCase
    implements UseCase<JournalEntry, JournalEntry> {
  AnalyzeJournalEntryStatsUseCase(
    this._remoteDbDataSource,
    this._journalEntryRepository,
  );

  final RemoteDbDataSource _remoteDbDataSource;
  final JournalEntryRepository _journalEntryRepository;

  @override
  Future<Result<JournalEntry>> call(JournalEntry entry) async {
    LoggerService.logDebug(
      'AnalyzeJournalEntryStatsUseCase: analyzing entry entryId=${entry.id} '
      'timePeriod=${entry.timePeriod.timePeriodType.name} '
      'isGuided=${entry.guidedJournalQuestionSetId != null} '
      'alreadyAnalyzed=${entry.aiAnalyzedAtUtc != null}',
    );
    try {
      if (entry.guidedJournalQuestionSetId != null) {
        return const Failure(
          'Only unguided daily journal entries can use AI analysis.',
        );
      }
      if (entry.timePeriod.timePeriodType != TimePeriodType.day) {
        return const Failure(
          'Only daily journal entries can use AI analysis.',
        );
      }
      if (entry.aiAnalyzedAtUtc != null) {
        return const Failure('This journal entry was already analyzed.');
      }

      final response = await _remoteDbDataSource.analyzeJournalEntryStats(
        entry.id,
        AnalyzeJournalEntryStatsRequestDto(
          headline: entry.headline,
          content: entry.content,
        ),
      );

      switch (response) {
        case Failure(:final message, :final errorCode):
          return Failure(
            _mapErrorMessage(errorCode, message),
            errorCode: errorCode,
          );
        case Success(:final value):
          final updatedEntry = entry.copyWith(
            gainedStrength: value.gainedStrength,
            gainedIntelligence: value.gainedIntelligence,
            gainedSocial: value.gainedSocial,
            gainedVitality: value.gainedVitality,
            gainedClarity: value.gainedClarity,
            gainedCharisma: value.gainedCharisma,
            gainedWillpower: value.gainedWillpower,
            aiAnalyzedAtUtc: value.aiAnalyzedAtUtc.toUtc(),
            updatedAtUtc: value.aiAnalyzedAtUtc.toUtc(),
          );

          final saveResult = await _journalEntryRepository.saveFromRemote(
            updatedEntry,
          );

          return switch (saveResult) {
            Success() => Success(updatedEntry),
            Failure(:final message, :final errorCode) => Failure(
              message,
              errorCode: errorCode,
            ),
          };
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to analyze journal entry';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  String _mapErrorMessage(ApiErrorCode? errorCode, String fallback) {
    return switch (errorCode) {
      ApiErrorCode.journalAnalysisAlreadyDone =>
        'This journal entry was already analyzed.',
      ApiErrorCode.journalAnalysisNotAllowed =>
        'Only unguided daily journal entries can use AI analysis.',
      ApiErrorCode.journalAnalysisInvalidResult =>
        'AI response could not be processed. Please try again.',
      ApiErrorCode.journalAnalysisFailed =>
        'AI analysis failed. Please try again later.',
      _ => fallback,
    };
  }
}
