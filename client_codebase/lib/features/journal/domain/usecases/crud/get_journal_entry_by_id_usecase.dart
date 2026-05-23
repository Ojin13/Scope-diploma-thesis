import 'package:injectable/injectable.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetJournalEntryByIdUsecase {
  GetJournalEntryByIdUsecase(this._repository);

  final JournalEntryRepository _repository;

  Future<Result<JournalEntry>> call(String entryId) async {
    try {
      return await _repository.getById(entryId);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch journal entry by id';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
