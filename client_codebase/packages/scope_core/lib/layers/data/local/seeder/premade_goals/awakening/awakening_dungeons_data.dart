import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/awakening/awakening_ids.dart';

class AwakeningDungeonsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  // Dungeons
  static List<PremadeDungeonsTableData> dungeons = [
    PremadeDungeonsTableData(
      id: AwakeningIds.dungeonFog,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Fog of Autopilot',
      description:
          'For years you moved through your days without questioning the '
          'routine. The Fog kept everything comfortable and familiar - and invisible. '
          'Now that you have started paying attention, it does not want to let go. '
          'Time to cut through it.',
      backgroundImageIndex: 0,
    ),
    PremadeDungeonsTableData(
      id: AwakeningIds.dungeonHaze,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Haze of Inertia',
      description:
          'At the end of every comfortable rut there is a threshold guarded '
          'by the pull of old defaults. The Haze is not a monster you fight with brute '
          "strength - it is the quiet fog that whispers 'maybe tomorrow' and 'this is "
          "fine enough.' Time to prove you can walk through it.",
      backgroundImageIndex: 0,
    ),
  ];

  // Encounters
  static List<PremadeDungeonEncountersTableData> encounters = [
    PremadeDungeonEncountersTableData(
      id: AwakeningIds.encounterFog,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: AwakeningIds.dungeonFog,
      sortOrder: 0,
    ),
    PremadeDungeonEncountersTableData(
      id: AwakeningIds.encounterHaze,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: AwakeningIds.dungeonHaze,
      sortOrder: 0,
    ),
  ];

  // Dungeon Monsters
  static List<PremadeDungeonMonstersTableData> dungeonMonsters = [
    // The Fog of Autopilot (Week 1)
    // 2 regular + 1 boss (user has 2 habits: Mage + Healer)

    // Flying regular: Shadow Bat - evasive fog creature
    PremadeDungeonMonstersTableData(
      id: AwakeningIds.dmFogFlying,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: AwakeningIds.encounterFog,
      premadeMonsterId: DefaultDbData.monsterShadowBatId,
      level: 2,
      position: 0,
      powerScalar: 1,
      isBoss: false,
    ),
    // Brawler regular: Moss Golem - heavy/sluggish
    PremadeDungeonMonstersTableData(
      id: AwakeningIds.dmFogBrawler,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: AwakeningIds.encounterFog,
      premadeMonsterId: DefaultDbData.monsterMossGolemId,
      level: 2,
      position: 1,
      powerScalar: 1,
      isBoss: false,
    ),
    // MagicalBeast boss: Imp Lord - illusion/dark magic
    PremadeDungeonMonstersTableData(
      id: AwakeningIds.dmFogBoss,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: AwakeningIds.encounterFog,
      premadeMonsterId: DefaultDbData.monsterImpLordId,
      level: 0,
      position: 2,
      powerScalar: 1,
      isBoss: true,
    ),

    // The Haze of Inertia (Week 2)
    // 3 regular + 1 boss (user has 3 habits: Mage + Healer + Knight)

    // Brawler regular: Ogre Brute - sluggishness/inertia
    PremadeDungeonMonstersTableData(
      id: AwakeningIds.dmHazeBrawler,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: AwakeningIds.encounterHaze,
      premadeMonsterId: DefaultDbData.monsterOgreBruteId,
      level: 4,
      position: 0,
      powerScalar: 1,
      isBoss: false,
    ),
    // MagicalBeast regular: Mushroom Spore - fog/distraction
    PremadeDungeonMonstersTableData(
      id: AwakeningIds.dmHazeMagicBeast,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: AwakeningIds.encounterHaze,
      premadeMonsterId: DefaultDbData.monsterMushroomSporeId,
      level: 4,
      position: 1,
      powerScalar: 1,
      isBoss: false,
    ),
    // Flying regular: Dire Bat - restlessness/evasion
    PremadeDungeonMonstersTableData(
      id: AwakeningIds.dmHazeFlying,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: AwakeningIds.encounterHaze,
      premadeMonsterId: DefaultDbData.monsterDireBatId,
      level: 3,
      position: 2,
      powerScalar: 1,
      isBoss: false,
    ),
    // Shaman boss: Plague Bearer - lethargy/drain
    PremadeDungeonMonstersTableData(
      id: AwakeningIds.dmHazeBoss,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: AwakeningIds.encounterHaze,
      premadeMonsterId: DefaultDbData.monsterPlagueBearerId,
      level: 0,
      position: 3,
      powerScalar: 1,
      isBoss: true,
    ),
  ];

  // Required Habits
  static List<PremadeDungeonRequiredHabitsTableData> requiredHabits = [
    // The Fog of Autopilot requires: journal + water
    PremadeDungeonRequiredHabitsTableData(
      id: AwakeningIds.drhFogJournal,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: AwakeningIds.dungeonFog,
      premadeHabitId: AwakeningIds.habitJournal,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: AwakeningIds.drhFogWater,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: AwakeningIds.dungeonFog,
      premadeHabitId: AwakeningIds.habitDrinkWater,
    ),
    // The Haze of Inertia requires: journal + water + stretching
    PremadeDungeonRequiredHabitsTableData(
      id: AwakeningIds.drhHazeJournal,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: AwakeningIds.dungeonHaze,
      premadeHabitId: AwakeningIds.habitJournal,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: AwakeningIds.drhHazeWater,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: AwakeningIds.dungeonHaze,
      premadeHabitId: AwakeningIds.habitDrinkWater,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: AwakeningIds.drhHazeStretching,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: AwakeningIds.dungeonHaze,
      premadeHabitId: AwakeningIds.habitStretching,
    ),
  ];
}
