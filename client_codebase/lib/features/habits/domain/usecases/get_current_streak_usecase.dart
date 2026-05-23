import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/services/streak_service.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetCurrentStreakUseCase implements UseCase<int, Habit> {
  GetCurrentStreakUseCase();

  @override
  Future<Result<int>> call(Habit habit) async {
    try {
      final streakService = StreakService();
      final currentStreak = streakService.getCurrentStreak(habit);
      return currentStreak;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to log habit completion';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
