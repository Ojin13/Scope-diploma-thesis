import 'package:injectable/injectable.dart';
import 'package:scope/app/services/idempotency_key_builder.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/goals/domain/usecases/crud/create_next_sub_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/dto/create_next_sub_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/unlock_sub_goal_early_dto.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// deduct gold first, create the goal second. insufficient gold leaves it uncreated.
@injectable
class UnlockSubGoalEarlyUseCase
    implements UseCase<void, UnlockSubGoalEarlyDto> {
  UnlockSubGoalEarlyUseCase(
    this._userRepository,
    this._userEventQueuer,
    this._createNextSubGoalUseCase,
  );

  final UserRepository _userRepository;
  final UserEventQueuer _userEventQueuer;
  final CreateNextSubGoalUseCase _createNextSubGoalUseCase;

  @override
  Future<Result<void>> call(UnlockSubGoalEarlyDto dto) async {
    LoggerService.logDebug(
      'UnlockSubGoalEarlyUseCase: unlocking early '
      'parent=${dto.parentGoal.id} premadeSubGoal=${dto.premadeSubGoal.id} '
      'goldCost=${dto.goldCost}',
    );
    try {
      if (dto.goldCost > 0) {
        final goldResult = await _userRepository.grantGold(-dto.goldCost);
        if (goldResult is Failure) {
          return const Failure('Insufficient gold for early unlock');
        }

        await _userEventQueuer.queueGrantRewardEvent(
          goldAmount: -dto.goldCost,
          expAmount: 0,
          reason: RewardReason.earlySubGoalUnlock,
          idempotencyKey: IdempotencyKeyBuilder.earlySubGoalUnlock(
            dto.parentGoal.id,
            dto.premadeSubGoal.id,
          ),
        );
      }

      // anchor on plannedStart so the time period stays as originally planned
      final result = await _createNextSubGoalUseCase(
        CreateNextSubGoalDto(
          parentGoal: dto.parentGoal,
          premadeSubGoal: dto.premadeSubGoal,
          anchor: dto.plannedStart,
        ),
      );

      switch (result) {
        case Success():
          return const Success(null);
        case Failure(:final message):
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to unlock sub-goal early';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
