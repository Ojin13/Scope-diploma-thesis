import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetAllHabitsUseCase implements UseCase<Stream<List<Habit>>, NoParams> {
  GetAllHabitsUseCase(this.habitRepository);
  HabitRepository habitRepository;

  @override
  Future<Result<Stream<List<Habit>>>> call(_) async {
    try {
      return habitRepository.getHydratedStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch habits';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
