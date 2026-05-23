import 'package:injectable/injectable.dart';
import 'package:scope/app/services/idempotency_key_builder.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/goals/domain/repository/infocard_repository.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// returns the linked goal id so the caller can run goal auto-complete check
@injectable
class CompleteInfocardUsecase {
  CompleteInfocardUsecase(
    this._infocardRepository,
    this._userRepository,
    this._userEventQueuer,
  );

  final InfocardRepository _infocardRepository;
  final UserRepository _userRepository;
  final UserEventQueuer _userEventQueuer;

  Future<Result<String?>> call(String infocardId) async {
    LoggerService.logDebug(
      'CompleteInfocardUsecase: completing infocard=$infocardId',
    );
    try {
      final getResult = await _infocardRepository.getById(infocardId);
      final infocard = switch (getResult) {
        Failure(:final message) => () {
          LoggerService.logError(message);
          return null;
        }(),
        Success(:final value) => value,
      };
      if (infocard == null) {
        return const Failure('Failed to fetch infocard');
      }

      if (infocard.isRead) {
        return const Success(null);
      }

      // generic update also sets needsSync and updatedAtUtc
      final markResult = await _infocardRepository.update(
        infocard.copyWith(isRead: true),
      );
      if (markResult is Failure) {
        return const Failure('Failed to mark infocard as read');
      }

      const expAmount = ExpCalculationService.infocardCompletionExp;
      await _userRepository.grantExp(expAmount);
      await _userEventQueuer.queueGrantRewardEvent(
        goldAmount: 0,
        expAmount: expAmount,
        reason: RewardReason.infocardCompletion,
        idempotencyKey: IdempotencyKeyBuilder.infocardCompletion(infocardId),
      );

      return Success(infocard.goalId);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to complete infocard';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
