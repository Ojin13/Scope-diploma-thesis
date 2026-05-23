import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/engine/battle_engine.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/services/avatar_unit_factory.dart';
import 'package:scope/features/battle/domain/services/monster_unit_factory.dart';
import 'package:scope/features/battle/domain/services/soldier_unit_factory.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';

@injectable
class BattleSetupService {
  BattleSetupService(
    this._soldierUnitFactory,
    this._monsterUnitFactory,
    this._avatarUnitFactory,
  );

  final SoldierUnitFactory _soldierUnitFactory;
  final MonsterUnitFactory _monsterUnitFactory;
  final AvatarUnitFactory _avatarUnitFactory;

  BattleUnit soldierToBattleUnit({
    required Soldier soldier,
    required FormationPosition position,
    required double habitHpPercent,
  }) {
    return _soldierUnitFactory.create(
      soldier: soldier,
      position: position,
      habitHpPercent: habitHpPercent,
    );
  }

  BattleUnit monsterToBattleUnit({
    required PremadeMonster monster,
    required int level,
    required FormationPosition position,
    double powerScalar = 1.0,
    bool isBoss = false,
    Random? random,
  }) {
    return _monsterUnitFactory.create(
      monster: monster,
      level: level,
      position: position,
      powerScalar: powerScalar,
      isBoss: isBoss,
      random: random,
    );
  }

  Future<BattleUnit> createAvatarFromUser({
    required AppUser user,
    required int level,
    RealLifeStats? realLifeStats,
  }) {
    return _avatarUnitFactory.createFromUser(
      user: user,
      level: level,
      realLifeStats: realLifeStats,
    );
  }

  BattleUnit createAvatarFromOpponent({
    required UserEquipmentProfile profile,
  }) {
    return _avatarUnitFactory.createFromOpponent(profile: profile);
  }

  BattleEngine createEngine({
    required List<BattleUnit> playerUnits,
    required List<BattleUnit> enemyUnits,
    Random? random,
  }) {
    return BattleEngine(
      playerUnits: playerUnits,
      enemyUnits: enemyUnits,
      effectSystem: EffectSystem(),
      skillDefinitions: SkillRegistry.all,
      random: random,
    );
  }
}
