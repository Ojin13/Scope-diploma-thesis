import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/engine/battle_engine.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_mode.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/models/turn_result.dart';
import 'package:scope/features/battle/domain/services/battle_real_life_stats_service.dart';
import 'package:scope/features/battle/domain/services/battle_setup_service.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/services/avatar_stats_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

class PvpBattleSetup {
  const PvpBattleSetup({
    required this.playerAvatar,
    required this.opponentAvatar,
  });

  final BattleUnit playerAvatar;
  final BattleUnit opponentAvatar;

  TurnResult runFight() {
    final engine = BattleEngine(
      playerUnits: [playerAvatar],
      enemyUnits: [opponentAvatar],
      effectSystem: EffectSystem(),
      skillDefinitions: SkillRegistry.all,
    );
    return engine.executeBossPhase(
      avatar: playerAvatar,
      boss: opponentAvatar,
      mode: BattleMode.arena,
    );
  }
}

@injectable
class StartPvpBattleUseCase {
  StartPvpBattleUseCase(
    this._authRepository,
    this._userRepository,
    this._battleRealLifeStatsService,
    this._battleSetupService,
  );

  final AuthRepository _authRepository;
  final UserRepository _userRepository;
  final BattleRealLifeStatsService _battleRealLifeStatsService;
  final BattleSetupService _battleSetupService;

  Future<Result<PvpBattleSetup>> call(UserEquipmentProfile opponent) async {
    LoggerService.logDebug(
      'StartPvpBattleUseCase: setting up PvP battle '
      'opponentAvatarClass=${opponent.avatarClass?.name} '
      'opponentExp=${opponent.expAmount}',
    );
    try {
      final currentUserId = _authRepository.getCurrentUserIdOrThrow();
      final userResult = await _userRepository.getById(currentUserId);
      final currentUser = userResult.getValue();
      if (currentUser == null) {
        return const Failure('Current user not found');
      }

      if (currentUser.avatarClass == null) {
        return const Failure('Current user has no avatar class selected');
      }

      if (opponent.avatarClass == null) {
        return const Failure('Opponent has no avatar class selected');
      }

      final realLifeStats = await _battleRealLifeStatsService
          .computeFromRepositories(
            registrationDate: currentUser.createdAt,
          );

      // 3. Create current user's avatar (loads equipment from local DB)
      final playerLevel = AvatarStatsService.calculateLevel(currentUser);
      final playerAvatar = await _battleSetupService.createAvatarFromUser(
        user: currentUser,
        level: playerLevel,
        realLifeStats: realLifeStats,
      );

      final opponentAvatar = _battleSetupService.createAvatarFromOpponent(
        profile: opponent,
      );

      return Success(
        PvpBattleSetup(
          playerAvatar: playerAvatar,
          opponentAvatar: opponentAvatar,
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.logError('Failed to set up PvP battle', e, stackTrace);
      return Failure('Failed to set up PvP battle: $e');
    }
  }
}
