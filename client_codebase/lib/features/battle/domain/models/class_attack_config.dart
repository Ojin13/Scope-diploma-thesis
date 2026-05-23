import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

enum AttackLungeStyle {
  // Moves toward target (melee fighters).
  melee,

  // Bobs in place (casters and ranged).
  cast,
}

enum AttackProjectileStyle { melee, magic, arrow, claws }

class ClassAttackConfig {
  const ClassAttackConfig({
    this.lungeStyle = AttackLungeStyle.melee,
    this.projectileStyle = AttackProjectileStyle.melee,
  });

  final AttackLungeStyle lungeStyle;

  final AttackProjectileStyle projectileStyle;

  static const Map<SoldierClassType, ClassAttackConfig> soldierAttacks = {
    SoldierClassType.knight: ClassAttackConfig(),
    SoldierClassType.mage: ClassAttackConfig(
      lungeStyle: AttackLungeStyle.cast,
      projectileStyle: AttackProjectileStyle.magic,
    ),
    SoldierClassType.healer: ClassAttackConfig(
      lungeStyle: AttackLungeStyle.cast,
      projectileStyle: AttackProjectileStyle.magic,
    ),
    SoldierClassType.bard: ClassAttackConfig(
      lungeStyle: AttackLungeStyle.cast,
      projectileStyle: AttackProjectileStyle.magic,
    ),
  };

  static const Map<MonsterClassType, ClassAttackConfig> monsterAttacks = {
    MonsterClassType.brawler: ClassAttackConfig(
      projectileStyle: AttackProjectileStyle.claws,
    ),
    MonsterClassType.magicalBeast: ClassAttackConfig(
      projectileStyle: AttackProjectileStyle.claws,
    ),
    MonsterClassType.shaman: ClassAttackConfig(
      projectileStyle: AttackProjectileStyle.claws,
    ),
    MonsterClassType.flying: ClassAttackConfig(
      projectileStyle: AttackProjectileStyle.claws,
    ),
  };

  static const Map<AvatarClass, ClassAttackConfig> avatarAttacks = {
    AvatarClass.knight: ClassAttackConfig(),
    AvatarClass.wizard: ClassAttackConfig(
      lungeStyle: AttackLungeStyle.cast,
      projectileStyle: AttackProjectileStyle.magic,
    ),
    AvatarClass.archer: ClassAttackConfig(
      projectileStyle: AttackProjectileStyle.arrow,
    ),
    AvatarClass.rogue: ClassAttackConfig(),
  };
}
