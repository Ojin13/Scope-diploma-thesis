import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/turn_result.dart';
import 'package:scope/features/battle/domain/services/battle_setup_service.dart';
import 'package:scope/features/battle/domain/usecases/dto/boss_phase_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

class BossPhaseResult {
  const BossPhaseResult({
    required this.turnResult,
    required this.bossUnit,
    required this.avatarUnit,
  });

  final TurnResult turnResult;
  final BattleUnit bossUnit;
  final BattleUnit avatarUnit;
}

@injectable
class StartBossPhaseUseCase {
  StartBossPhaseUseCase(this._battleSetupService);

  final BattleSetupService _battleSetupService;

  Future<BossPhaseResult> call(BossPhaseDto dto) async {
    try {
      LoggerService.logDebug(
        'Starting boss phase: bossMonsterId=${dto.bossMonster.id}, '
        'bossLevel=${dto.bossLevel}, powerScalar=${dto.bossPowerScalar}',
      );

      final bossUnit = _battleSetupService.monsterToBattleUnit(
        monster: dto.bossMonster,
        level: dto.bossLevel,
        powerScalar: dto.bossPowerScalar,
        isBoss: true,
        position: FormationPosition.front,
      );

      final avatarUnit = await _battleSetupService.createAvatarFromUser(
        user: dto.currentUser,
        level: AvatarStatsService.calculateLevel(dto.currentUser),
        realLifeStats: dto.realLifeStats,
      );

      final turnResult = dto.engine.executeBossPhase(
        avatar: avatarUnit,
        boss: bossUnit,
      );

      return BossPhaseResult(
        turnResult: turnResult,
        bossUnit: bossUnit,
        avatarUnit: avatarUnit,
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.logError('Failed to start boss phase', e, stackTrace);
      rethrow;
    }
  }
}
