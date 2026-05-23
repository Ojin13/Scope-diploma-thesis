import 'package:injectable/injectable.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_core/utils/uuid_util.dart';

@injectable
class DeleteHabitCompletionLogUseCase
    implements UseCase<int, ({String logId, bool isBadHabit})> {
  DeleteHabitCompletionLogUseCase({
    required this.habitCompletionLogRepository,
    required UserRepository userRepository,
    required UserEventQueuer completionEventService,
  }) : _userRepository = userRepository,
       _completionEventService = completionEventService;
  final HabitCompletionLogRepository habitCompletionLogRepository;
  final UserRepository _userRepository;
  final UserEventQueuer _completionEventService;

  @override
  Future<Result<int>> call(({String logId, bool isBadHabit}) params) async {
    LoggerService.logDebug(
      'DeleteHabitCompletionLogUseCase: deleting log=${params.logId} '
      'isBadHabit=${params.isBadHabit}',
    );
    try {
      // TODO(optional): Recalculate granted stats for the day when a log is deleted
      // so other capped logs may regain stats they lost to the daily cap
      final operationId = createUuid();
      final result = await habitCompletionLogRepository.delete(
        params.logId,
        operationId: operationId,
      );

      if (result is Failure) {
        throw Exception('Failed to delete habit completion log');
      }

      // bad habit deletion restores silver, good habit deletion refunds it
      final silverDelta = params.isBadHabit ? 1 : -1;
      await _userRepository.grantExp(-ExpCalculationService.habitLogExp);
      await _userRepository.grantSilver(silverDelta);

      await _completionEventService.queueGrantRewardEvent(
        goldAmount: 0,
        expAmount: -ExpCalculationService.habitLogExp,
        silverAmount: silverDelta,
        reason: RewardReason.habitCompletion,
      );

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete habit completion log';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
