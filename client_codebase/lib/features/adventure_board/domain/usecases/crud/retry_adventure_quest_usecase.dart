import 'package:injectable/injectable.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_repository.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class RetryAdventureQuestUseCase implements UseCase<void, AdventureQuest> {
  RetryAdventureQuestUseCase(
    this._userRepository,
    this._questRepository,
    this._userEventQueuer,
  );

  final UserRepository _userRepository;
  final AdventureQuestRepository _questRepository;
  final UserEventQueuer _userEventQueuer;

  @override
  Future<Result<void>> call(AdventureQuest quest) async {
    LoggerService.logDebug(
      'RetryAdventureQuestUseCase: retrying quest questId=${quest.id} '
      'retryCost=${quest.retryCost}',
    );
    try {
      if (!quest.isDefeated) {
        const msg = 'Quest is not in defeated state';
        LoggerService.logWarning(msg);
        return const Failure(msg);
      }

      final retryCost = quest.retryCost;

      final userResult = await _userRepository.getCurrentUser();
      switch (userResult) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          if (value == null) {
            const msg = 'No current user found';
            LoggerService.logWarning(msg);
            return const Failure(msg);
          }
          if (value.goldAmount < retryCost) {
            const msg = 'Insufficient gold for retry';
            LoggerService.logWarning(
              'Cannot retry quest "${quest.name}". '
              'Has ${value.goldAmount}g, needs ${retryCost}g',
            );
            return const Failure(msg);
          }
      }

      final deductResult = await _userRepository.grantGold(-retryCost);
      switch (deductResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to deduct retry cost for quest "${quest.name}"',
            message,
          );
          return Failure(message);
        case Success():
          break;
      }

      final updatedQuest = quest.copyWith(
        isDefeated: false,
        updatedAtUtc: MockableDate.utcNow(),
      );
      final updateResult = await _questRepository.update(updatedQuest);
      switch (updateResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to reset defeated state for quest "${quest.name}"',
            message,
          );
          return Failure(message);
        case Success():
          await _userEventQueuer.queueGrantRewardEvent(
            goldAmount: -retryCost,
            expAmount: 0,
            reason: RewardReason.questRetry,
          );
          LoggerService.logDebug(
            'Retry cost ${retryCost}g deducted for quest "${quest.name}"',
          );
          return const Success(null);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to process quest retry';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
