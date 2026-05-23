import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class UpdateHabitCompletionLogUseCase
    implements UseCase<HabitCompletionLog, HabitCompletionLog> {
  UpdateHabitCompletionLogUseCase({required this.habitCompletionLogRepository});
  final HabitCompletionLogRepository habitCompletionLogRepository;

  @override
  Future<Result<HabitCompletionLog>> call(HabitCompletionLog log) async {
    LoggerService.logDebug(
      'UpdateHabitCompletionLogUseCase: updating log=${log.id} '
      'habit=${log.habitId}',
    );
    try {
      final result = await habitCompletionLogRepository.update(log);

      if (result is Failure) {
        throw Exception('Failed to update habit completion log');
      }

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update habit completion log';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
