import 'package:injectable/injectable.dart';
import 'package:scope/features/achievements/domain/services/achievement_check_service.dart';
import 'package:scope/features/arena/domain/usecases/grant_arena_victory_reward_usecase.dart';
import 'package:scope/features/arena/domain/usecases/record_arena_fight_usecase.dart';
import 'package:scope/features/battle/domain/usecases/crud/run_pvp_fight_usecase.dart';
import 'package:scope/features/battle/domain/usecases/crud/start_pvp_battle_usecase.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';

@injectable
class PvpBattleFacade {
  PvpBattleFacade(
    this.startPvpBattleUseCase,
    this.runPvpFightUseCase,
    this.completeChecklistItemUseCase,
    this.recordArenaFightUseCase,
    this.grantArenaVictoryRewardUseCase,
    this.achievementCheckService,
  );

  final StartPvpBattleUseCase startPvpBattleUseCase;
  final RunPvpFightUseCase runPvpFightUseCase;
  final CompleteChecklistItemUseCase completeChecklistItemUseCase;
  final RecordArenaFightUseCase recordArenaFightUseCase;
  final GrantArenaVictoryRewardUseCase grantArenaVictoryRewardUseCase;
  final AchievementCheckService achievementCheckService;
}
