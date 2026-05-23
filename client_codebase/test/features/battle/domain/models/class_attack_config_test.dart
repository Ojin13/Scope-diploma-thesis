import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

void main() {
  group('ClassAttackConfig', () {
    test('has a visual config for every soldier class', () {
      expect(
        ClassAttackConfig.soldierAttacks.length,
        SoldierClassType.values.length,
      );
      for (final classType in SoldierClassType.values) {
        expect(
          ClassAttackConfig.soldierAttacks.containsKey(classType),
          isTrue,
          reason: 'Missing visual config for $classType',
        );
      }
    });

    test('has a visual config for every monster class', () {
      expect(
        ClassAttackConfig.monsterAttacks.length,
        MonsterClassType.values.length,
      );
      for (final classType in MonsterClassType.values) {
        expect(
          ClassAttackConfig.monsterAttacks.containsKey(classType),
          isTrue,
          reason: 'Missing visual config for $classType',
        );
      }
    });

    test('has a visual config for every avatar class', () {
      expect(
        ClassAttackConfig.avatarAttacks.length,
        AvatarClass.values.length,
      );
      for (final avatarClass in AvatarClass.values) {
        expect(
          ClassAttackConfig.avatarAttacks.containsKey(avatarClass),
          isTrue,
          reason: 'Missing visual config for $avatarClass',
        );
      }
    });

    test('mage uses cast lunge and magic projectile', () {
      final config = ClassAttackConfig.soldierAttacks[SoldierClassType.mage]!;
      expect(config.lungeStyle, AttackLungeStyle.cast);
      expect(config.projectileStyle, AttackProjectileStyle.magic);
    });

    test('monsters all use claws projectile style', () {
      for (final config in ClassAttackConfig.monsterAttacks.values) {
        expect(config.projectileStyle, AttackProjectileStyle.claws);
      }
    });

    test('archer avatar uses arrow projectile', () {
      final config = ClassAttackConfig.avatarAttacks[AvatarClass.archer]!;
      expect(config.projectileStyle, AttackProjectileStyle.arrow);
    });
  });
}
