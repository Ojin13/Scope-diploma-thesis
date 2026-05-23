import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit_completion_projection.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_projection_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetProjectionsByPremadeHabitIdUseCase
    implements UseCase<Stream<List<HabitCompletionProjection>>, String> {
  GetProjectionsByPremadeHabitIdUseCase(this.projectionRepository);
  final HabitCompletionProjectionRepository projectionRepository;

  @override
  Future<Result<Stream<List<HabitCompletionProjection>>>> call(
    String premadeHabitId,
  ) async {
    try {
      return projectionRepository.getProjectionsByPremadeHabitId(
        premadeHabitId,
      );
    } on Exception catch (e, stackTrace) {
      final msg =
          'Failed to fetch projections for premade habit ID: $premadeHabitId';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }
}
