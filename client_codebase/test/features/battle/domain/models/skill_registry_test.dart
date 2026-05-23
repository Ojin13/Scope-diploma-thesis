import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';

void main() {
  group('SkillRegistry', () {
    test('all IDs are unique', () {
      final ids = SkillRegistry.all.keys.toSet();
      expect(ids, hasLength(SkillRegistry.all.length));
    });

    test('contains all soldier class mappings', () {
      expect(SkillRegistry.byClass.keys, containsAll(SoldierClassType.values));
      for (final classType in SoldierClassType.values) {
        expect(
          SkillRegistry.byClass[classType],
          isNotNull,
          reason: 'Missing soldier class mapping for ${classType.name}',
        );
        expect(
          SkillRegistry.byClass[classType]!.length,
          4,
          reason: 'Each soldier class should expose 4 skills',
        );
      }
    });

    test('contains known monster skill IDs in all map', () {
      final expectedSkillIds = [
        SkillRegistry.monsterBaseBrawlerStrike.id,
        SkillRegistry.monsterBaseMagicalBeastVoidBolt.id,
        SkillRegistry.monsterBaseFlyingSwoop.id,
        SkillRegistry.monsterBaseShamanHexStrike.id,
        SkillRegistry.monsterShadowDive.id,
        SkillRegistry.monsterCrushingBlow.id,
        SkillRegistry.monsterDarkBurst.id,
        SkillRegistry.monsterDarkMend.id,
        SkillRegistry.monsterCorrosiveVenom.id,
        SkillRegistry.monsterSoulSiphon.id,
        SkillRegistry.monsterManaSiphon.id,
        SkillRegistry.monsterUnwillingPull.id,
      ];

      for (final skillId in expectedSkillIds) {
        expect(
          SkillRegistry.all.containsKey(skillId),
          isTrue,
          reason: 'SkillRegistry.all should contain $skillId',
        );
      }
    });

    test('monster loadout includes all regular monsters', () {
      final regularMonsterIds = [
        SkillRegistry.monsterGoblinScoutId,
        SkillRegistry.monsterSkeletonWarriorId,
        SkillRegistry.monsterDarkMageId,
        SkillRegistry.monsterForestTrollId,
        SkillRegistry.monsterShadowBatId,
        SkillRegistry.monsterSwampWitchId,
        SkillRegistry.monsterVenomousSpiderId,
      ];

      expect(
        SkillRegistry.monsterLoadoutByMonsterId.keys,
        containsAll(regularMonsterIds),
      );

      for (final monsterId in regularMonsterIds) {
        final loadout = SkillRegistry.monsterLoadoutByMonsterId[monsterId]!;
        expect(
          loadout,
          isNotEmpty,
          reason: '$monsterId loadout should not be empty',
        );
      }
    });

    test('regular monsters have 2 skills each', () {
      final regularMonsterIds = [
        SkillRegistry.monsterGoblinScoutId,
        SkillRegistry.monsterSkeletonWarriorId,
        SkillRegistry.monsterDarkMageId,
        SkillRegistry.monsterForestTrollId,
        SkillRegistry.monsterShadowBatId,
        SkillRegistry.monsterSwampWitchId,
        SkillRegistry.monsterVenomousSpiderId,
      ];

      for (final monsterId in regularMonsterIds) {
        final loadout = SkillRegistry.monsterLoadoutByMonsterId[monsterId]!;
        expect(
          loadout,
          hasLength(2),
          reason: '$monsterId should have 2 skills',
        );
      }
    });

    test('boss monsters are not in loadout map (use class base attack)', () {
      final bossMonsterIds = [
        SkillRegistry.monsterStoneGolemId,
        SkillRegistry.monsterFireDrakeId,
        SkillRegistry.monsterLichId,
      ];

      for (final monsterId in bossMonsterIds) {
        expect(
          SkillRegistry.monsterLoadoutByMonsterId.containsKey(monsterId),
          isFalse,
          reason:
              '$monsterId should not be in loadout map (bosses use '
              'class base attack fallback)',
        );
      }
    });

    test('monster skills are cooldown-driven (no charge costs)', () {
      for (final loadout in SkillRegistry.monsterLoadoutByMonsterId.values) {
        for (final skill in loadout) {
          expect(
            skill.costsCharges,
            isFalse,
            reason: 'Monster skill ${skill.id} should not cost charges',
          );
        }
      }
    });

    test(
      'monster loadout helper returns fallback base attack for unknown ID',
      () {
        final skills = SkillRegistry.monsterSkillIds(
          monsterId: 'missing-id',
          monsterClass: MonsterClassType.magicalBeast,
        );

        expect(
          skills,
          equals([SkillRegistry.monsterBaseMagicalBeastVoidBolt.id]),
        );
      },
    );

    test('monster loadout helper returns configured loadout for known ID', () {
      final skills = SkillRegistry.monsterSkillIds(
        monsterId: SkillRegistry.monsterDarkMageId,
        monsterClass: MonsterClassType.magicalBeast,
      );

      expect(
        skills,
        equals([
          SkillRegistry.monsterBaseMagicalBeastVoidBolt.id,
          SkillRegistry.monsterDarkBurst.id,
        ]),
      );
    });
  });
}
