import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetPremadeHabitsUseCase
    implements UseCase<Stream<List<PremadeHabit>>, NoParams> {
  GetPremadeHabitsUseCase(this.premadeHabitRepository);
  PremadeHabitRepository premadeHabitRepository;

  @override
  Future<Result<Stream<List<PremadeHabit>>>> call(_) async {
    try {
      return premadeHabitRepository.getHydratedStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch premade habits';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
