import 'package:injectable/injectable.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetAllJournalEntriesUsecase
    implements UseCase<Stream<List<JournalEntry>>, NoParams> {
  GetAllJournalEntriesUsecase(this.journalEntryRepository);
  final JournalEntryRepository journalEntryRepository;

  @override
  Future<Result<Stream<List<JournalEntry>>>> call(_) async {
    try {
      return journalEntryRepository.getHydratedStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch journal entries';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
