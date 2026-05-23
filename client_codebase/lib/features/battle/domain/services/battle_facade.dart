import 'package:injectable/injectable.dart';
import 'package:scope/features/achievements/domain/services/achievement_check_service.dart';
import 'package:scope/features/adventure_board/domain/usecases/crud/complete_adventure_quest_usecase.dart';
import 'package:scope/features/adventure_board/domain/usecases/crud/start_adventure_battle_usecase.dart';
import 'package:scope/features/battle/domain/usecases/crud/apply_battle_rewards_usecase.dart';
import 'package:scope/features/battle/domain/usecases/crud/start_battle_usecase.dart';
import 'package:scope/features/battle/domain/usecases/crud/start_boss_phase_usecase.dart';

@injectable
class BattleFacade {
  BattleFacade(
    this.startBattleUseCase,
    this.applyBattleRewardsUseCase,
    this.startAdventureBattleUseCase,
    this.completeAdventureQuestUseCase,
    this.startBossPhaseUseCase,
    this.achievementCheckService,
  );

  final StartBattleUseCase startBattleUseCase;
  final ApplyBattleRewardsUseCase applyBattleRewardsUseCase;
  final StartAdventureBattleUseCase startAdventureBattleUseCase;
  final CompleteAdventureQuestUseCase completeAdventureQuestUseCase;
  final StartBossPhaseUseCase startBossPhaseUseCase;
  final AchievementCheckService achievementCheckService;
}
