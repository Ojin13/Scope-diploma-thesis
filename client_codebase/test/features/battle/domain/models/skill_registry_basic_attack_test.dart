import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';

void main() {
  group('SkillRegistry.byClass', () {
    for (final entry in SkillRegistry.byClass.entries) {
      test('${entry.key.name} has exactly one isBasicAttack skill', () {
        final basicAttacks = entry.value
            .where((skill) => skill.isBasicAttack)
            .toList();
        expect(
          basicAttacks,
          hasLength(1),
          reason:
              '${entry.key.name} must tag exactly one skill with '
              'isBasicAttack: true (found ${basicAttacks.length}: '
              '${basicAttacks.map((s) => s.id).toList()})',
        );
        expect(basicAttacks.single.chargeCost, 0);
      });
    }
  });

  group('SkillRegistry.monsterBaseSkillByClass', () {
    for (final entry in SkillRegistry.monsterBaseSkillByClass.entries) {
      test('${entry.key.name} base skill is tagged isBasicAttack', () {
        expect(entry.value.isBasicAttack, isTrue);
        expect(entry.value.chargeCost, 0);
      });
    }

    test('all monster classes have a base skill mapping', () {
      for (final monsterClass in MonsterClassType.values) {
        expect(
          SkillRegistry.monsterBaseSkillByClass.containsKey(monsterClass),
          isTrue,
          reason: 'Missing base skill for monster class ${monsterClass.name}',
        );
      }
    });

    test('all soldier classes appear in byClass', () {
      for (final soldierClass in SoldierClassType.values) {
        expect(
          SkillRegistry.byClass.containsKey(soldierClass),
          isTrue,
          reason: 'Missing skill list for soldier class ${soldierClass.name}',
        );
      }
    });
  });
}
