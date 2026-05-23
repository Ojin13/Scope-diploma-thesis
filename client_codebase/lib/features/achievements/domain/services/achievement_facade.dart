import 'package:injectable/injectable.dart';
import 'package:scope/features/achievements/domain/usecases/get_achievement_unlock_percentages_usecase.dart';
import 'package:scope/features/achievements/domain/usecases/get_all_achievement_definitions_usecase.dart';

@injectable
class AchievementFacade {
  AchievementFacade(
    this.getAllDefinitionsUseCase,
    this.getUnlockPercentagesUseCase,
  );

  final GetAllAchievementDefinitionsUseCase getAllDefinitionsUseCase;
  final GetAchievementUnlockPercentagesUseCase getUnlockPercentagesUseCase;
}
