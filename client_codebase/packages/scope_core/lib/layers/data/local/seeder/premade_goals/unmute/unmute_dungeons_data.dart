import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/seeder/premade_goals/unmute/unmute_ids.dart';

class UnmuteDungeonsData {
  static final DateTime _ts = DefaultDbData.systemCreationDate;

  // Dungeons
  static List<PremadeDungeonsTableData> dungeons = [
    PremadeDungeonsTableData(
      id: UnmuteIds.dungeonSilence,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Silence',
      description:
          'Years of low volume, broken eye contact, and staying small in '
          'every room you entered. The Silence is the sum of all those small '
          'retreats. It filled the space you gave up. Time to take it back.',
      backgroundImageIndex: 0,
    ),
    PremadeDungeonsTableData(
      id: UnmuteIds.dungeonWall,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Three-Second Wall',
      description:
          'The gap between seeing an opportunity and acting on it - the '
          'place where a thousand potential conversations went to die. Every '
          'time you saw someone worth talking to and hesitated past three '
          'seconds, the wall grew higher. This week you have been putting '
          'cracks in it. Time to break through.',
      backgroundImageIndex: 1,
    ),
    PremadeDungeonsTableData(
      id: UnmuteIds.dungeonKept,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      name: 'The Silence You Kept',
      description:
          'For years you had things to say and did not say them. Questions '
          'you wanted to ask and swallowed. Conversations you could have '
          'started and walked past. The Silence grew comfortable because it '
          'went unchallenged. Final battle. Time to prove that the person you '
          'have been practicing being is the real one.',
      backgroundImageIndex: 2,
    ),
  ];

  // Encounters
  static List<PremadeDungeonEncountersTableData> encounters = [
    PremadeDungeonEncountersTableData(
      id: UnmuteIds.encounterSilence,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: UnmuteIds.dungeonSilence,
      sortOrder: 0,
    ),
    PremadeDungeonEncountersTableData(
      id: UnmuteIds.encounterWall,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: UnmuteIds.dungeonWall,
      sortOrder: 0,
    ),
    PremadeDungeonEncountersTableData(
      id: UnmuteIds.encounterKept,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: UnmuteIds.dungeonKept,
      sortOrder: 0,
    ),
  ];

  // Dungeon Monsters
  static List<PremadeDungeonMonstersTableData> dungeonMonsters = [
    // The Silence (W1)
    // 2 regular + 1 boss

    // Shadow Wraith - MagicalBeast
    PremadeDungeonMonstersTableData(
      id: UnmuteIds.dmSilenceMagicBeast,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: UnmuteIds.encounterSilence,
      premadeMonsterId: DefaultDbData.monsterShadowWraithId,
      level: 2,
      position: 0,
      powerScalar: 1,
      isBoss: false,
    ),
    // Shadow Bat - Flying
    PremadeDungeonMonstersTableData(
      id: UnmuteIds.dmSilenceFlying,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: UnmuteIds.encounterSilence,
      premadeMonsterId: DefaultDbData.monsterShadowBatId,
      level: 2,
      position: 1,
      powerScalar: 1,
      isBoss: false,
    ),
    // Wraith King - MagicalBeast boss
    PremadeDungeonMonstersTableData(
      id: UnmuteIds.dmSilenceBoss,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: UnmuteIds.encounterSilence,
      premadeMonsterId: DefaultDbData.monsterWraithKingId,
      level: 0,
      position: 2,
      powerScalar: 1,
      isBoss: true,
    ),

    // The Three-Second Wall (W2)
    // 3 regular + 1 boss

    // Moss Golem - Brawler
    PremadeDungeonMonstersTableData(
      id: UnmuteIds.dmWallBrawler,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: UnmuteIds.encounterWall,
      premadeMonsterId: DefaultDbData.monsterMossGolemId,
      level: 4,
      position: 0,
      powerScalar: 1,
      isBoss: false,
    ),
    // Imp - MagicalBeast
    PremadeDungeonMonstersTableData(
      id: UnmuteIds.dmWallMagicBeast,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: UnmuteIds.encounterWall,
      premadeMonsterId: DefaultDbData.monsterImpId,
      level: 4,
      position: 1,
      powerScalar: 1,
      isBoss: false,
    ),
    // Cursed Shaman - Shaman
    PremadeDungeonMonstersTableData(
      id: UnmuteIds.dmWallShaman,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: UnmuteIds.encounterWall,
      premadeMonsterId: DefaultDbData.monsterCursedShamanId,
      level: 3,
      position: 2,
      powerScalar: 1,
      isBoss: false,
    ),
    // Iron Colossus - Brawler boss
    PremadeDungeonMonstersTableData(
      id: UnmuteIds.dmWallBoss,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: UnmuteIds.encounterWall,
      premadeMonsterId: DefaultDbData.monsterIronColossusId,
      level: 0,
      position: 3,
      powerScalar: 1,
      isBoss: true,
    ),

    // The Silence You Kept (W3)
    // 3 regular + 1 boss

    // Necromancer - MagicalBeast
    PremadeDungeonMonstersTableData(
      id: UnmuteIds.dmKeptMagicBeast,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: UnmuteIds.encounterKept,
      premadeMonsterId: DefaultDbData.monsterNecromancerId,
      level: 5,
      position: 0,
      powerScalar: 1,
      isBoss: false,
    ),
    // Gargoyle - Flying
    PremadeDungeonMonstersTableData(
      id: UnmuteIds.dmKeptFlying,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: UnmuteIds.encounterKept,
      premadeMonsterId: DefaultDbData.monsterGargoyleId,
      level: 5,
      position: 1,
      powerScalar: 1,
      isBoss: false,
    ),
    // Plague Bearer - Shaman
    PremadeDungeonMonstersTableData(
      id: UnmuteIds.dmKeptShaman,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: UnmuteIds.encounterKept,
      premadeMonsterId: DefaultDbData.monsterPlagueBearerId,
      level: 4,
      position: 2,
      powerScalar: 1,
      isBoss: false,
    ),
    // Specter Lord - MagicalBeast boss
    PremadeDungeonMonstersTableData(
      id: UnmuteIds.dmKeptBoss,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonEncounterId: UnmuteIds.encounterKept,
      premadeMonsterId: DefaultDbData.monsterSpecterLordId,
      level: 0,
      position: 3,
      powerScalar: 1,
      isBoss: true,
    ),
  ];

  // Required Habits
  static List<PremadeDungeonRequiredHabitsTableData> requiredHabits = [
    // The Silence requires: journal + compliment
    PremadeDungeonRequiredHabitsTableData(
      id: UnmuteIds.drhSilenceJournal,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: UnmuteIds.dungeonSilence,
      premadeHabitId: UnmuteIds.habitJournal,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: UnmuteIds.drhSilenceCompliment,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: UnmuteIds.dungeonSilence,
      premadeHabitId: UnmuteIds.habitCompliment,
    ),
    // The Three-Second Wall requires: journal + compliment + conversation
    PremadeDungeonRequiredHabitsTableData(
      id: UnmuteIds.drhWallJournal,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: UnmuteIds.dungeonWall,
      premadeHabitId: UnmuteIds.habitJournal,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: UnmuteIds.drhWallCompliment,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: UnmuteIds.dungeonWall,
      premadeHabitId: UnmuteIds.habitCompliment,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: UnmuteIds.drhWallConversation,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: UnmuteIds.dungeonWall,
      premadeHabitId: UnmuteIds.habitMeaningfulConversation,
    ),
    // The Silence You Kept requires: journal + compliment + conversation
    PremadeDungeonRequiredHabitsTableData(
      id: UnmuteIds.drhKeptJournal,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: UnmuteIds.dungeonKept,
      premadeHabitId: UnmuteIds.habitJournal,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: UnmuteIds.drhKeptCompliment,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: UnmuteIds.dungeonKept,
      premadeHabitId: UnmuteIds.habitCompliment,
    ),
    PremadeDungeonRequiredHabitsTableData(
      id: UnmuteIds.drhKeptConversation,
      createdAt: _ts,
      updatedAtUtc: _ts,
      needsSync: false,
      isDeleted: false,
      premadeDungeonId: UnmuteIds.dungeonKept,
      premadeHabitId: UnmuteIds.habitMeaningfulConversation,
    ),
  ];
}
