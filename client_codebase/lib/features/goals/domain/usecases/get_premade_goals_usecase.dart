import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetPremadeGoalsUseCase
    implements UseCase<Stream<List<PremadeGoal>>, NoParams> {
  GetPremadeGoalsUseCase(this._premadeGoalRepository);
  final PremadeGoalRepository _premadeGoalRepository;

  @override
  Future<Result<Stream<List<PremadeGoal>>>> call(_) async {
    try {
      return _premadeGoalRepository.getHydratedStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch premade goals';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
