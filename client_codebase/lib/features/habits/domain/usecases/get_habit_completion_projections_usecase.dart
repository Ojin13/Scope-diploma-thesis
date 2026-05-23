import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit_completion_projection.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_projection_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetHabitCompletionProjectionsUseCase
    implements UseCase<Stream<List<HabitCompletionProjection>>, NoParams> {
  GetHabitCompletionProjectionsUseCase(this.projectionRepository);
  final HabitCompletionProjectionRepository projectionRepository;

  @override
  Future<Result<Stream<List<HabitCompletionProjection>>>> call(_) async {
    try {
      return projectionRepository.getHydratedStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch habit completion projections';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
