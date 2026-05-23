import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/dopamine_detox/dopamine_detox_ids.dart';

class DopamineDetoxDungeonsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  // Dungeons
  static List<PremadeDungeonsTableData> dungeons = [
    PremadeDungeonsTableData(
      id: DopamineDetoxIds.dungeonScrollPit,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Scroll Pit',
      description:
          'An endless pit of flickering content that pulls you deeper '
          'with every glance. The walls are lined with notifications and the floor '
          'is paved with unread feeds. Every piece of bait is designed to keep you '
          'sinking. Time to climb out.',
      backgroundImageIndex: 0,
    ),
    PremadeDungeonsTableData(
      id: DopamineDetoxIds.dungeonFeed,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Feed of Infinite Noise',
      description:
          'An endless stream of content cascades through a cavernous '
          'hall - every piece designed to hold your gaze for one more second. The '
          'creatures that dwell here feed on fragmented attention and scattered '
          'thoughts. To pass through, your focus must be stronger than the pull.',
      backgroundImageIndex: 1,
    ),
    PremadeDungeonsTableData(
      id: DopamineDetoxIds.dungeonVoid,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Void of Restlessness',
      description:
          'Deep beneath the noise of the world lies the Void - a '
          'place of absolute stillness where nothing entertains, nothing distracts, '
          'and nothing fills the silence. The creatures here are born from the '
          'restlessness you have been learning to master. To defeat them, you must '
          'prove that you can stand in the quiet and not flinch.',
      backgroundImageIndex: 2,
    ),
    PremadeDungeonsTableData(
      id: DopamineDetoxIds.dungeonAlgorithm,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: "The Algorithm's Last Stand",
      description:
          'At the heart of every feed, every recommendation engine, '
          'every autoplay queue sits the Algorithm - a tireless optimizer that '
          'learned exactly what keeps you hooked. You have spent a month proving '
          'that you are more than a collection of impulses to be exploited. Now '
          'it makes its final attempt to pull you back. Show it that you have '
          'outgrown its design.',
      backgroundImageIndex: 3,
    ),
  ];

  // Encounters
  static List<PremadeDungeonEncountersTableData> encounters = [
    PremadeDungeonEncountersTableData(
      id: DopamineDetoxIds.encounterScrollPit,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonScrollPit,
      sortOrder: 0,
    ),
    PremadeDungeonEncountersTableData(
      id: DopamineDetoxIds.encounterFeed,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonFeed,
      sortOrder: 0,
    ),
    PremadeDungeonEncountersTableData(
      id: DopamineDetoxIds.encounterVoid,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonVoid,
      sortOrder: 0,
    ),
    PremadeDungeonEncountersTableData(
      id: DopamineDetoxIds.encounterAlgorithm,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonAlgorithm,
      sortOrder: 0,
    ),
  ];

  // Dungeon Monsters
  static List<PremadeDungeonMonstersTableData> dungeonMonsters = [
    // The Scroll Pit (Week 1)
    // 2 regular + 1 boss (user has 2 habits: Mage + Healer)

    // MagicalBeast regular: Naga Sorcerer
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmScrollPitMagicBeast,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterScrollPit,
      premadeMonsterId: DefaultDbData.monsterNagaSorcererId,
      level: 2,
      position: 0,
      powerScalar: 1,
      isBoss: false,
    ),
    // Flying regular: Fire Sprite
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmScrollPitFlying,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterScrollPit,
      premadeMonsterId: DefaultDbData.monsterFireSpriteId,
      level: 2,
      position: 1,
      powerScalar: 1,
      isBoss: false,
    ),
    // Boss: Naga Queen
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmScrollPitBoss,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterScrollPit,
      premadeMonsterId: DefaultDbData.monsterNagaQueenId,
      level: 0,
      position: 2,
      powerScalar: 1,
      isBoss: true,
    ),

    // The Feed of Infinite Noise (Week 2)
    // 3 regular + 1 boss (user has 3 habits: Mage + Healer + Mage)

    // Brawler regular: Iron Golem
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmFeedBrawler,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterFeed,
      premadeMonsterId: DefaultDbData.monsterIronGolemId,
      level: 4,
      position: 0,
      powerScalar: 1,
      isBoss: false,
    ),
    // MagicalBeast regular: Basilisk
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmFeedMagicBeast,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterFeed,
      premadeMonsterId: DefaultDbData.monsterBasiliskId,
      level: 4,
      position: 1,
      powerScalar: 1,
      isBoss: false,
    ),
    // Flying regular: Wyvern
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmFeedFlying,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterFeed,
      premadeMonsterId: DefaultDbData.monsterWyvernId,
      level: 3,
      position: 2,
      powerScalar: 1,
      isBoss: false,
    ),
    // Boss: War Shaman
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmFeedBoss,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterFeed,
      premadeMonsterId: DefaultDbData.monsterWarShamanId,
      level: 0,
      position: 3,
      powerScalar: 1,
      isBoss: true,
    ),

    // The Void of Restlessness (Week 3)
    // 3 regular + 1 boss (user has 3 habits: Mage + Healer + Mage)

    // Brawler regular: Troll Berserker
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmVoidBrawler,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterVoid,
      premadeMonsterId: DefaultDbData.monsterTrollBerserkerId,
      level: 6,
      position: 0,
      powerScalar: 1,
      isBoss: false,
    ),
    // MagicalBeast regular: Specter
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmVoidMagicBeast,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterVoid,
      premadeMonsterId: DefaultDbData.monsterSpecterId,
      level: 5,
      position: 1,
      powerScalar: 1,
      isBoss: false,
    ),
    // Flying regular: Gargoyle
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmVoidFlying,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterVoid,
      premadeMonsterId: DefaultDbData.monsterGargoyleId,
      level: 5,
      position: 2,
      powerScalar: 1,
      isBoss: false,
    ),
    // Boss: Iron Colossus
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmVoidBoss,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterVoid,
      premadeMonsterId: DefaultDbData.monsterIronColossusId,
      level: 0,
      position: 3,
      powerScalar: 1,
      isBoss: true,
    ),

    // The Algorithm's Last Stand (Week 4)
    // 3 regular + 1 boss

    // Brawler regular: Cyclops
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmAlgorithmBrawler,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterAlgorithm,
      premadeMonsterId: DefaultDbData.monsterCyclopsId,
      level: 7,
      position: 0,
      powerScalar: 1,
      isBoss: false,
    ),
    // MagicalBeast regular: Necromancer
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmAlgorithmMagicBeast,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterAlgorithm,
      premadeMonsterId: DefaultDbData.monsterNecromancerId,
      level: 7,
      position: 1,
      powerScalar: 1,
      isBoss: false,
    ),
    // Flying regular: Elder Wyrm
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmAlgorithmFlying,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterAlgorithm,
      premadeMonsterId: DefaultDbData.monsterElderWyrmId,
      level: 6,
      position: 2,
      powerScalar: 1,
      isBoss: false,
    ),
    // Boss: Lich
    PremadeDungeonMonstersTableData(
      id: DopamineDetoxIds.dmAlgorithmBoss,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: DopamineDetoxIds.encounterAlgorithm,
      premadeMonsterId: DefaultDbData.monsterLichId,
      level: 0,
      position: 3,
      powerScalar: 1,
      isBoss: true,
    ),
  ];

  // Required Habits
  static List<PremadeDungeonRequiredHabitsTableData> requiredHabits = [
    // The Scroll Pit requires: detox + boredom
    PremadeDungeonRequiredHabitsTableData(
      id: DopamineDetoxIds.drhScrollPitDetox,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonScrollPit,
      premadeHabitId: DopamineDetoxIds.habitDigitalDetox,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: DopamineDetoxIds.drhScrollPitBoredom,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonScrollPit,
      premadeHabitId: DopamineDetoxIds.habitEmbraceBoredom,
    ),
    // The Feed of Infinite Noise requires: detox + boredom + readBook
    PremadeDungeonRequiredHabitsTableData(
      id: DopamineDetoxIds.drhFeedDetox,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonFeed,
      premadeHabitId: DopamineDetoxIds.habitDigitalDetox,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: DopamineDetoxIds.drhFeedBoredom,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonFeed,
      premadeHabitId: DopamineDetoxIds.habitEmbraceBoredom,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: DopamineDetoxIds.drhFeedReadBook,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonFeed,
      premadeHabitId: DopamineDetoxIds.habitReadBook,
    ),
    // The Void of Restlessness requires: detox + readBook + meditate
    PremadeDungeonRequiredHabitsTableData(
      id: DopamineDetoxIds.drhVoidDetox,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonVoid,
      premadeHabitId: DopamineDetoxIds.habitDigitalDetox,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: DopamineDetoxIds.drhVoidReadBook,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonVoid,
      premadeHabitId: DopamineDetoxIds.habitReadBook,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: DopamineDetoxIds.drhVoidMeditate,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonVoid,
      premadeHabitId: DopamineDetoxIds.habitMeditate,
    ),
    // The Algorithm's Last Stand requires: detox + boredom + readBook
    PremadeDungeonRequiredHabitsTableData(
      id: DopamineDetoxIds.drhAlgorithmDetox,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonAlgorithm,
      premadeHabitId: DopamineDetoxIds.habitDigitalDetox,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: DopamineDetoxIds.drhAlgorithmBoredom,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonAlgorithm,
      premadeHabitId: DopamineDetoxIds.habitEmbraceBoredom,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: DopamineDetoxIds.drhAlgorithmReadBook,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: DopamineDetoxIds.dungeonAlgorithm,
      premadeHabitId: DopamineDetoxIds.habitReadBook,
    ),
  ];
}
