import 'package:scope/features/battle/domain/engine/battle_engine.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';

class BossPhaseDto {
  const BossPhaseDto({
    required this.engine,
    required this.bossMonster,
    required this.bossLevel,
    required this.currentUser,
    this.bossPowerScalar = 1.0,
    this.realLifeStats,
  });

  final BattleEngine engine;
  final PremadeMonster bossMonster;
  final int bossLevel;
  final AppUser currentUser;
  final double bossPowerScalar;
  final RealLifeStats? realLifeStats;
}
