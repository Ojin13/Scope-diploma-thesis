import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/battle/domain/engine/battle_engine.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';

class BattleSession {
  const BattleSession({
    required this.engine,
    required this.playerUnits,
    required this.currentUser,
    this.bossMonster,
    this.bossLevel,
    this.bossPowerScalar = 1.0,
    this.realLifeStats,
    this.hasSoldierPhase = true,
    this.questImagePath,
    this.adventureQuest,
  });

  final BattleEngine engine;

  final List<BattleUnit> playerUnits;

  final AppUser currentUser;

  final PremadeMonster? bossMonster;

  final int? bossLevel;

  final double bossPowerScalar;

  final RealLifeStats? realLifeStats;

  final bool hasSoldierPhase;

  final String? questImagePath;

  final AdventureQuest? adventureQuest;

  // Whether this battle has a boss phase after the soldier phase.
  bool get hasBossPhase => bossMonster != null;
}
