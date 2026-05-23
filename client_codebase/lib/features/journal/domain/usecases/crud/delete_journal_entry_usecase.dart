import 'package:injectable/injectable.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class DeleteJournalEntryUsecase implements UseCase<void, JournalEntry> {
  DeleteJournalEntryUsecase(
    this.journalEntryRepository,
    this._userRepository,
    this._completionEventService,
  );
  final JournalEntryRepository journalEntryRepository;
  final UserRepository _userRepository;
  final UserEventQueuer _completionEventService;

  @override
  Future<Result<void>> call(JournalEntry entry) async {
    LoggerService.logDebug(
      'DeleteJournalEntryUsecase: deleting entry entryId=${entry.id} '
      'purpose=${entry.purpose.name} '
      'timePeriod=${entry.timePeriod.timePeriodType.name}',
    );
    try {
      final operationId = createUuid();
      final result = await journalEntryRepository.delete(
        entry.id,
        operationId: operationId,
      );

      if (result is Failure) {
        throw Exception('Failed to delete journal entry');
      }

      // optimistic revoke, restored on undo
      final journalExp = ExpCalculationService.calculateJournalEntryExp(
        entry.content.length,
      );
      await _userRepository.grantExp(-journalExp);
      await _userRepository.grantSilver(-1);

      await _completionEventService.queueGrantRewardEvent(
        goldAmount: 0,
        expAmount: -journalExp,
        silverAmount: -1,
        reason: RewardReason.journalEntryCreation,
      );

      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete journal entry';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
