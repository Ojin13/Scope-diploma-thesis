import 'package:injectable/injectable.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class UndoJournalEntryDeletionUsecase implements UseCase<void, JournalEntry> {
  UndoJournalEntryDeletionUsecase(
    this._journalEntryRepository,
    this._userRepository,
    this._completionEventService,
    this._unitOfWork,
  );
  final JournalEntryRepository _journalEntryRepository;
  final UserRepository _userRepository;
  final UserEventQueuer _completionEventService;
  final UnitOfWork _unitOfWork;

  @override
  Future<Result<void>> call(JournalEntry entry) async {
    LoggerService.logDebug(
      'UndoJournalEntryDeletionUsecase: restoring entry entryId=${entry.id} '
      'purpose=${entry.purpose.name}',
    );
    try {
      return await _unitOfWork.transaction(() async {
        final result = await _journalEntryRepository.restore(entry.id);
        if (result is Failure) {
          throw Exception('Failed to restore journal entry');
        }

        final journalExp = ExpCalculationService.calculateJournalEntryExp(
          entry.content.length,
        );
        await _userRepository.grantExp(journalExp);
        await _userRepository.grantSilver(1);

        await _completionEventService.queueGrantRewardEvent(
          goldAmount: 0,
          expAmount: journalExp,
          silverAmount: 1,
          reason: RewardReason.journalEntryCreation,
        );

        return const Success(null);
      });
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to restore journal entry';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
