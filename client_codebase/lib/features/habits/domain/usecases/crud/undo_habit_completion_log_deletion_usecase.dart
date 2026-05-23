import 'package:injectable/injectable.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart';
import 'package:scope/features/habits/domain/usecases/dto/undo_habit_completion_log_deletion_dto.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class UndoHabitCompletionLogDeletionUseCase
    implements UseCase<HabitCompletionLog, UndoHabitCompletionLogDeletionDto> {
  UndoHabitCompletionLogDeletionUseCase({
    required this.habitCompletionLogRepository,
    required UserRepository userRepository,
    required UserEventQueuer completionEventService,
    required UnitOfWork unitOfWork,
  }) : _userRepository = userRepository,
       _completionEventService = completionEventService,
       _unitOfWork = unitOfWork;

  final HabitCompletionLogRepository habitCompletionLogRepository;
  final UserRepository _userRepository;
  final UserEventQueuer _completionEventService;
  final UnitOfWork _unitOfWork;

  @override
  Future<Result<HabitCompletionLog>> call(
    UndoHabitCompletionLogDeletionDto dto,
  ) async {
    LoggerService.logDebug(
      'UndoHabitCompletionLogDeletionUseCase: restoring log=${dto.logId} '
      'isBadHabit=${dto.isBadHabit}',
    );
    try {
      return await _unitOfWork.transaction(() async {
        final result = await habitCompletionLogRepository.restore(dto.logId);
        if (result is Failure) {
          throw Exception('Failed to restore habit completion log');
        }

        // Re-grant XP and silver that were revoked during deletion
        // Delete does: grantExp(-habitLogExp), grantSilver(isBadHabit ? 1 : -1)
        // Undo reverses: grantExp(+habitLogExp), grantSilver(isBadHabit ? -1 : 1)
        final silverDelta = dto.isBadHabit ? -1 : 1;
        await _userRepository.grantExp(ExpCalculationService.habitLogExp);
        await _userRepository.grantSilver(silverDelta);

        // Queue compensating grant reward event for backend sync
        await _completionEventService.queueGrantRewardEvent(
          goldAmount: 0,
          expAmount: ExpCalculationService.habitLogExp,
          silverAmount: silverDelta,
          reason: RewardReason.habitCompletion,
        );

        return result;
      });
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to restore habit completion log';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
