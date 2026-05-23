import 'package:injectable/injectable.dart';
import 'package:scope/features/achievements/domain/models/achievement_definition.dart';
import 'package:scope/features/achievements/domain/repository/achievement_definition_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class GetAllAchievementDefinitionsUseCase
    implements UseCase<Stream<List<AchievementDefinition>>, NoParams> {
  GetAllAchievementDefinitionsUseCase(this._repository);
  final AchievementDefinitionRepository _repository;

  @override
  Future<Result<Stream<List<AchievementDefinition>>>> call(_) async {
    try {
      return _repository.getHydratedStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch achievement definitions';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
