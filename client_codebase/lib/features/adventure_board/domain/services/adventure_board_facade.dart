import 'package:injectable/injectable.dart';
import 'package:scope/features/adventure_board/domain/services/daily_quest_service.dart';
import 'package:scope/features/adventure_board/domain/usecases/crud/complete_adventure_quest_usecase.dart';
import 'package:scope/features/adventure_board/domain/usecases/crud/retry_adventure_quest_usecase.dart';
import 'package:scope/features/adventure_board/domain/usecases/crud/start_adventure_battle_usecase.dart';

@injectable
class AdventureBoardFacade {
  AdventureBoardFacade(
    this.dailyQuestService,
    this.startAdventureBattleUseCase,
    this.completeAdventureQuestUseCase,
    this.retryAdventureQuestUseCase,
  );

  final DailyQuestService dailyQuestService;
  final StartAdventureBattleUseCase startAdventureBattleUseCase;
  final CompleteAdventureQuestUseCase completeAdventureQuestUseCase;
  final RetryAdventureQuestUseCase retryAdventureQuestUseCase;
}
