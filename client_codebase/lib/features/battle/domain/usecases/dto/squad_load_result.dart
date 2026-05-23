import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';

class SquadLoadResult {
  const SquadLoadResult({
    required this.enemyUnits,
    this.bossMonster,
    this.bossLevel,
    this.bossPowerScalar = 1.0,
  });

  final List<BattleUnit> enemyUnits;

  final PremadeMonster? bossMonster;

  final int? bossLevel;

  final double bossPowerScalar;
}
