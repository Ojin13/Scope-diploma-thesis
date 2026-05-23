import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';

// weights are percentages that sum to 100, used to derive combat stats
class MonsterArchetype {
  const MonsterArchetype({
    required this.id,
    required this.name,
    required this.monsterClass,
    required this.weights,
  });

  final String id;
  final String name;
  final MonsterClassType monsterClass;
  final Map<String, int> weights;
}

abstract class MonsterArchetypeRegistry {
  static const List<MonsterArchetype> all = [
    // Stone Golem - tanky Brawler, very slow
    MonsterArchetype(
      id: 'monster_stone_golem',
      name: 'Stone Golem',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 35,
        'strengthWeight': 22,
        'intelligenceWeight': 4,
        'speedWeight': 4,
        'luckWeight': 2,
        'vitalityWeight': 33,
      },
    ),
    // Fire Drake - balanced Brawler
    MonsterArchetype(
      id: 'monster_fire_drake',
      name: 'Fire Drake',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 20,
        'strengthWeight': 24,
        'intelligenceWeight': 16,
        'speedWeight': 8,
        'luckWeight': 8,
        'vitalityWeight': 24,
      },
    ),
    // Lich - magic powerhouse
    MonsterArchetype(
      id: 'monster_lich',
      name: 'Lich',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 12,
        'strengthWeight': 10,
        'intelligenceWeight': 37,
        'speedWeight': 10,
        'luckWeight': 12,
        'vitalityWeight': 19,
      },
    ),
    // Goblin Scout - fast, lucky glass cannon
    MonsterArchetype(
      id: 'monster_goblin_scout',
      name: 'Goblin Scout',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 12,
        'strengthWeight': 19,
        'intelligenceWeight': 8,
        'speedWeight': 23,
        'luckWeight': 27,
        'vitalityWeight': 11,
      },
    ),
    // Skeleton Warrior - armored bruiser
    MonsterArchetype(
      id: 'monster_skeleton_warrior',
      name: 'Skeleton Warrior',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 29,
        'strengthWeight': 21,
        'intelligenceWeight': 7,
        'speedWeight': 11,
        'luckWeight': 7,
        'vitalityWeight': 25,
      },
    ),
    // Dark Mage - INT-heavy glass cannon
    MonsterArchetype(
      id: 'monster_dark_mage',
      name: 'Dark Mage',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 8,
        'strengthWeight': 12,
        'intelligenceWeight': 40,
        'speedWeight': 16,
        'luckWeight': 12,
        'vitalityWeight': 12,
      },
    ),
    // Forest Troll - heavy tank
    MonsterArchetype(
      id: 'monster_forest_troll',
      name: 'Forest Troll',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 35,
        'strengthWeight': 24,
        'intelligenceWeight': 3,
        'speedWeight': 6,
        'luckWeight': 3,
        'vitalityWeight': 29,
      },
    ),
    // Shadow Bat - evasive striker
    MonsterArchetype(
      id: 'monster_shadow_bat',
      name: 'Shadow Bat',
      monsterClass: MonsterClassType.flying,
      weights: {
        'armorWeight': 7,
        'strengthWeight': 21,
        'intelligenceWeight': 10,
        'speedWeight': 24,
        'luckWeight': 28,
        'vitalityWeight': 10,
      },
    ),
    // Swamp Witch - Shaman support
    MonsterArchetype(
      id: 'monster_swamp_witch',
      name: 'Swamp Witch',
      monsterClass: MonsterClassType.shaman,
      weights: {
        'armorWeight': 16,
        'strengthWeight': 8,
        'intelligenceWeight': 28,
        'speedWeight': 12,
        'luckWeight': 12,
        'vitalityWeight': 24,
      },
    ),
    // Venomous Spider - magic + speed
    MonsterArchetype(
      id: 'monster_venomous_spider',
      name: 'Venomous Spider',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 12,
        'strengthWeight': 16,
        'intelligenceWeight': 32,
        'speedWeight': 20,
        'luckWeight': 16,
        'vitalityWeight': 4,
      },
    ),
    // Goblin Grunt - basic melee
    MonsterArchetype(
      id: 'monster_goblin_grunt',
      name: 'Goblin Grunt',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 17,
        'strengthWeight': 26,
        'intelligenceWeight': 4,
        'speedWeight': 22,
        'luckWeight': 13,
        'vitalityWeight': 18,
      },
    ),
    // Swamp Rat - weak, fast
    MonsterArchetype(
      id: 'monster_swamp_rat',
      name: 'Swamp Rat',
      monsterClass: MonsterClassType.flying,
      weights: {
        'armorWeight': 5,
        'strengthWeight': 14,
        'intelligenceWeight': 5,
        'speedWeight': 38,
        'luckWeight': 29,
        'vitalityWeight': 9,
      },
    ),
    // Mushroom Spore - magic + tanky
    MonsterArchetype(
      id: 'monster_mushroom_spore',
      name: 'Mushroom Spore',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 12,
        'strengthWeight': 4,
        'intelligenceWeight': 20,
        'speedWeight': 12,
        'luckWeight': 12,
        'vitalityWeight': 40,
      },
    ),
    // Feral Wolf - fast physical
    MonsterArchetype(
      id: 'monster_feral_wolf',
      name: 'Feral Wolf',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 12,
        'strengthWeight': 28,
        'intelligenceWeight': 4,
        'speedWeight': 28,
        'luckWeight': 16,
        'vitalityWeight': 12,
      },
    ),
    // Imp - magical trickster
    MonsterArchetype(
      id: 'monster_imp',
      name: 'Imp',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 8,
        'strengthWeight': 12,
        'intelligenceWeight': 28,
        'speedWeight': 24,
        'luckWeight': 16,
        'vitalityWeight': 12,
      },
    ),
    // Orc Warrior - STR-heavy bruiser
    MonsterArchetype(
      id: 'monster_orc_warrior',
      name: 'Orc Warrior',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 23,
        'strengthWeight': 27,
        'intelligenceWeight': 4,
        'speedWeight': 12,
        'luckWeight': 8,
        'vitalityWeight': 26,
      },
    ),
    // Skeleton Archer - ranged physical
    MonsterArchetype(
      id: 'monster_skeleton_archer',
      name: 'Skeleton Archer',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 12,
        'strengthWeight': 24,
        'intelligenceWeight': 4,
        'speedWeight': 24,
        'luckWeight': 20,
        'vitalityWeight': 16,
      },
    ),
    // Shadow Wraith - magical + evasive
    MonsterArchetype(
      id: 'monster_shadow_wraith',
      name: 'Shadow Wraith',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 4,
        'strengthWeight': 7,
        'intelligenceWeight': 36,
        'speedWeight': 25,
        'luckWeight': 18,
        'vitalityWeight': 10,
      },
    ),
    // Fire Sprite - fast magic
    MonsterArchetype(
      id: 'monster_fire_sprite',
      name: 'Fire Sprite',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 7,
        'strengthWeight': 11,
        'intelligenceWeight': 29,
        'speedWeight': 25,
        'luckWeight': 14,
        'vitalityWeight': 14,
      },
    ),
    // Harpy - fast Flying
    MonsterArchetype(
      id: 'monster_harpy',
      name: 'Harpy',
      monsterClass: MonsterClassType.flying,
      weights: {
        'armorWeight': 7,
        'strengthWeight': 23,
        'intelligenceWeight': 13,
        'speedWeight': 27,
        'luckWeight': 17,
        'vitalityWeight': 13,
      },
    ),
    // Dire Bat - flying DPS
    MonsterArchetype(
      id: 'monster_dire_bat',
      name: 'Dire Bat',
      monsterClass: MonsterClassType.flying,
      weights: {
        'armorWeight': 7,
        'strengthWeight': 23,
        'intelligenceWeight': 10,
        'speedWeight': 27,
        'luckWeight': 20,
        'vitalityWeight': 13,
      },
    ),
    // Wyvern - balanced flying
    MonsterArchetype(
      id: 'monster_wyvern',
      name: 'Wyvern',
      monsterClass: MonsterClassType.flying,
      weights: {
        'armorWeight': 13,
        'strengthWeight': 20,
        'intelligenceWeight': 17,
        'speedWeight': 20,
        'luckWeight': 13,
        'vitalityWeight': 17,
      },
    ),
    // Bog Witch - Shaman tank
    MonsterArchetype(
      id: 'monster_bog_witch',
      name: 'Bog Witch',
      monsterClass: MonsterClassType.shaman,
      weights: {
        'armorWeight': 14,
        'strengthWeight': 7,
        'intelligenceWeight': 29,
        'speedWeight': 11,
        'luckWeight': 11,
        'vitalityWeight': 28,
      },
    ),
    // Necromancer - INT-heavy caster
    MonsterArchetype(
      id: 'monster_necromancer',
      name: 'Necromancer',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 7,
        'strengthWeight': 7,
        'intelligenceWeight': 36,
        'speedWeight': 14,
        'luckWeight': 18,
        'vitalityWeight': 18,
      },
    ),
    // Cursed Shaman - support caster
    MonsterArchetype(
      id: 'monster_cursed_shaman',
      name: 'Cursed Shaman',
      monsterClass: MonsterClassType.shaman,
      weights: {
        'armorWeight': 14,
        'strengthWeight': 11,
        'intelligenceWeight': 29,
        'speedWeight': 14,
        'luckWeight': 11,
        'vitalityWeight': 21,
      },
    ),
    // Ogre Brute - heavy physical
    MonsterArchetype(
      id: 'monster_ogre_brute',
      name: 'Ogre Brute',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 26,
        'strengthWeight': 29,
        'intelligenceWeight': 3,
        'speedWeight': 6,
        'luckWeight': 7,
        'vitalityWeight': 29,
      },
    ),
    // Troll Berserker - raging DPS
    MonsterArchetype(
      id: 'monster_troll_berserker',
      name: 'Troll Berserker',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 15,
        'strengthWeight': 30,
        'intelligenceWeight': 3,
        'speedWeight': 15,
        'luckWeight': 12,
        'vitalityWeight': 25,
      },
    ),
    // Moss Golem - tanky Brawler
    MonsterArchetype(
      id: 'monster_moss_golem',
      name: 'Moss Golem',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 33,
        'strengthWeight': 20,
        'intelligenceWeight': 3,
        'speedWeight': 3,
        'luckWeight': 3,
        'vitalityWeight': 38,
      },
    ),
    // Naga Sorcerer - magic + vitality
    MonsterArchetype(
      id: 'monster_naga_sorcerer',
      name: 'Naga Sorcerer',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 10,
        'strengthWeight': 7,
        'intelligenceWeight': 31,
        'speedWeight': 17,
        'luckWeight': 14,
        'vitalityWeight': 21,
      },
    ),
    // Cave Beetle - armored bug
    MonsterArchetype(
      id: 'monster_cave_beetle',
      name: 'Cave Beetle',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 31,
        'strengthWeight': 19,
        'intelligenceWeight': 4,
        'speedWeight': 8,
        'luckWeight': 4,
        'vitalityWeight': 34,
      },
    ),
    // Tunnel Crawler - fast bug
    MonsterArchetype(
      id: 'monster_tunnel_crawler',
      name: 'Tunnel Crawler',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 11,
        'strengthWeight': 22,
        'intelligenceWeight': 4,
        'speedWeight': 29,
        'luckWeight': 18,
        'vitalityWeight': 16,
      },
    ),
    // Plague Bearer - Shaman debuffer
    MonsterArchetype(
      id: 'monster_plague_bearer',
      name: 'Plague Bearer',
      monsterClass: MonsterClassType.shaman,
      weights: {
        'armorWeight': 19,
        'strengthWeight': 12,
        'intelligenceWeight': 23,
        'speedWeight': 12,
        'luckWeight': 7,
        'vitalityWeight': 27,
      },
    ),
    // Bone Revenant - undead bruiser
    MonsterArchetype(
      id: 'monster_bone_revenant',
      name: 'Bone Revenant',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 30,
        'strengthWeight': 23,
        'intelligenceWeight': 3,
        'speedWeight': 10,
        'luckWeight': 7,
        'vitalityWeight': 27,
      },
    ),
    // Gargoyle - balanced flyer
    MonsterArchetype(
      id: 'monster_gargoyle',
      name: 'Gargoyle',
      monsterClass: MonsterClassType.flying,
      weights: {
        'armorWeight': 20,
        'strengthWeight': 17,
        'intelligenceWeight': 10,
        'speedWeight': 20,
        'luckWeight': 16,
        'vitalityWeight': 17,
      },
    ),
    // Basilisk - magic + tanky
    MonsterArchetype(
      id: 'monster_basilisk',
      name: 'Basilisk',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 13,
        'strengthWeight': 9,
        'intelligenceWeight': 25,
        'speedWeight': 16,
        'luckWeight': 19,
        'vitalityWeight': 18,
      },
    ),
    // Lich Acolyte - mid-tier caster
    MonsterArchetype(
      id: 'monster_lich_acolyte',
      name: 'Lich Acolyte',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 9,
        'strengthWeight': 6,
        'intelligenceWeight': 38,
        'speedWeight': 13,
        'luckWeight': 15,
        'vitalityWeight': 19,
      },
    ),
    // War Shaman - offensive Shaman
    MonsterArchetype(
      id: 'monster_war_shaman',
      name: 'War Shaman',
      monsterClass: MonsterClassType.shaman,
      weights: {
        'armorWeight': 17,
        'strengthWeight': 10,
        'intelligenceWeight': 24,
        'speedWeight': 14,
        'luckWeight': 11,
        'vitalityWeight': 24,
      },
    ),
    // Iron Golem - ultra tank
    MonsterArchetype(
      id: 'monster_iron_golem',
      name: 'Iron Golem',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 39,
        'strengthWeight': 19,
        'intelligenceWeight': 3,
        'speedWeight': 3,
        'luckWeight': 3,
        'vitalityWeight': 33,
      },
    ),
    // Phoenix Hatchling - magic + speed
    MonsterArchetype(
      id: 'monster_phoenix_hatchling',
      name: 'Phoenix Hatchling',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 7,
        'strengthWeight': 14,
        'intelligenceWeight': 24,
        'speedWeight': 24,
        'luckWeight': 17,
        'vitalityWeight': 14,
      },
    ),
    // Elder Wyrm - balanced elder dragon
    MonsterArchetype(
      id: 'monster_elder_wyrm',
      name: 'Elder Wyrm',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 16,
        'strengthWeight': 21,
        'intelligenceWeight': 16,
        'speedWeight': 16,
        'luckWeight': 13,
        'vitalityWeight': 18,
      },
    ),
    // Specter - magic + evasive
    MonsterArchetype(
      id: 'monster_specter',
      name: 'Specter',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 3,
        'strengthWeight': 3,
        'intelligenceWeight': 40,
        'speedWeight': 24,
        'luckWeight': 20,
        'vitalityWeight': 10,
      },
    ),
    // Cyclops - strong, slow
    MonsterArchetype(
      id: 'monster_cyclops',
      name: 'Cyclops',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 24,
        'strengthWeight': 30,
        'intelligenceWeight': 3,
        'speedWeight': 8,
        'luckWeight': 8,
        'vitalityWeight': 27,
      },
    ),
    // Goblin Warchief - boss Brawler
    MonsterArchetype(
      id: 'monster_goblin_warchief',
      name: 'Goblin Warchief',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 21,
        'strengthWeight': 27,
        'intelligenceWeight': 3,
        'speedWeight': 15,
        'luckWeight': 12,
        'vitalityWeight': 22,
      },
    ),
    // Ancient Beetle - armored boss
    MonsterArchetype(
      id: 'monster_ancient_beetle',
      name: 'Ancient Beetle',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 36,
        'strengthWeight': 18,
        'intelligenceWeight': 3,
        'speedWeight': 6,
        'luckWeight': 6,
        'vitalityWeight': 31,
      },
    ),
    // Alpha Wolf - fast boss
    MonsterArchetype(
      id: 'monster_alpha_wolf',
      name: 'Alpha Wolf',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 12,
        'strengthWeight': 30,
        'intelligenceWeight': 3,
        'speedWeight': 21,
        'luckWeight': 15,
        'vitalityWeight': 19,
      },
    ),
    // Imp Lord - magic boss
    MonsterArchetype(
      id: 'monster_imp_lord',
      name: 'Imp Lord',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 9,
        'strengthWeight': 9,
        'intelligenceWeight': 31,
        'speedWeight': 19,
        'luckWeight': 16,
        'vitalityWeight': 16,
      },
    ),
    // Harpy Queen - fast flying boss
    MonsterArchetype(
      id: 'monster_harpy_queen',
      name: 'Harpy Queen',
      monsterClass: MonsterClassType.flying,
      weights: {
        'armorWeight': 11,
        'strengthWeight': 19,
        'intelligenceWeight': 14,
        'speedWeight': 22,
        'luckWeight': 20,
        'vitalityWeight': 14,
      },
    ),
    // Orc Warlord - heavy physical boss
    MonsterArchetype(
      id: 'monster_orc_warlord',
      name: 'Orc Warlord',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 22,
        'strengthWeight': 30,
        'intelligenceWeight': 3,
        'speedWeight': 11,
        'luckWeight': 10,
        'vitalityWeight': 24,
      },
    ),
    // Wraith King - magic boss
    MonsterArchetype(
      id: 'monster_wraith_king',
      name: 'Wraith King',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 9,
        'strengthWeight': 6,
        'intelligenceWeight': 34,
        'speedWeight': 17,
        'luckWeight': 14,
        'vitalityWeight': 20,
      },
    ),
    // Naga Queen - magic boss
    MonsterArchetype(
      id: 'monster_naga_queen',
      name: 'Naga Queen',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 14,
        'strengthWeight': 8,
        'intelligenceWeight': 30,
        'speedWeight': 13,
        'luckWeight': 13,
        'vitalityWeight': 22,
      },
    ),
    // Wyvern Matriarch - balanced flying boss
    MonsterArchetype(
      id: 'monster_wyvern_matriarch',
      name: 'Wyvern Matriarch',
      monsterClass: MonsterClassType.flying,
      weights: {
        'armorWeight': 15,
        'strengthWeight': 21,
        'intelligenceWeight': 15,
        'speedWeight': 18,
        'luckWeight': 13,
        'vitalityWeight': 18,
      },
    ),
    // Ogre Chieftain - ultimate tank boss
    MonsterArchetype(
      id: 'monster_ogre_chieftain',
      name: 'Ogre Chieftain',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 25,
        'strengthWeight': 30,
        'intelligenceWeight': 3,
        'speedWeight': 7,
        'luckWeight': 7,
        'vitalityWeight': 28,
      },
    ),
    // Iron Colossus - ultra tank boss
    MonsterArchetype(
      id: 'monster_iron_colossus',
      name: 'Iron Colossus',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 38,
        'strengthWeight': 22,
        'intelligenceWeight': 3,
        'speedWeight': 3,
        'luckWeight': 2,
        'vitalityWeight': 32,
      },
    ),
    // Troll King - STR boss
    MonsterArchetype(
      id: 'monster_troll_king',
      name: 'Troll King',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 18,
        'strengthWeight': 30,
        'intelligenceWeight': 2,
        'speedWeight': 13,
        'luckWeight': 12,
        'vitalityWeight': 25,
      },
    ),
    // Specter Lord - ultimate magic boss
    MonsterArchetype(
      id: 'monster_specter_lord',
      name: 'Specter Lord',
      monsterClass: MonsterClassType.magicalBeast,
      weights: {
        'armorWeight': 5,
        'strengthWeight': 5,
        'intelligenceWeight': 37,
        'speedWeight': 21,
        'luckWeight': 19,
        'vitalityWeight': 13,
      },
    ),
    // Cyclops Elder - heavy hitter boss
    MonsterArchetype(
      id: 'monster_cyclops_elder',
      name: 'Cyclops Elder',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 25,
        'strengthWeight': 30,
        'intelligenceWeight': 2,
        'speedWeight': 7,
        'luckWeight': 9,
        'vitalityWeight': 27,
      },
    ),
    // Dragon Lord - ultimate balanced boss
    MonsterArchetype(
      id: 'monster_dragon_lord',
      name: 'Dragon Lord',
      monsterClass: MonsterClassType.brawler,
      weights: {
        'armorWeight': 17,
        'strengthWeight': 21,
        'intelligenceWeight': 17,
        'speedWeight': 14,
        'luckWeight': 12,
        'vitalityWeight': 19,
      },
    ),
  ];

  static MonsterArchetype? getById(String id) {
    for (final archetype in all) {
      if (archetype.id == id) return archetype;
    }
    return null;
  }
}
