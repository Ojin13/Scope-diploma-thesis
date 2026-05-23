import 'package:injectable/injectable.dart';
import 'package:scope/features/achievements/domain/repository/achievement_definition_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class GetAchievementUnlockPercentagesUseCase
    implements UseCase<Map<String, double>, NoParams> {
  GetAchievementUnlockPercentagesUseCase(this._repository);
  final AchievementDefinitionRepository _repository;

  @override
  Future<Result<Map<String, double>>> call(_) async {
    try {
      return await _repository.getUnlockPercentages();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch achievement unlock percentages';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
