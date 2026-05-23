import 'package:injectable/injectable.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope/features/journal/domain/usecases/dto/journal_entry_update_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class UpdateJournalEntryUsecase
    implements UseCase<void, JournalEntryUpdateDto> {
  UpdateJournalEntryUsecase(this.journalEntryRepository);
  final JournalEntryRepository journalEntryRepository;

  @override
  Future<Result<void>> call(JournalEntryUpdateDto dto) async {
    LoggerService.logDebug(
      'UpdateJournalEntryUsecase: updating entry entryId=${dto.entry.id} '
      'purpose=${dto.entry.purpose.name}',
    );
    try {
      final updatedEntry = dto.entry.copyWith(
        headline: dto.headline,
        content: dto.content,
      );

      final result = await journalEntryRepository.update(updatedEntry);

      if (result is Failure) {
        throw Exception('Failed to update journal entry');
      }

      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update journal entry';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
