// Shared ids for the Unmute premade goal. Used across the goal, task,
// infocard, dungeon, journal, and connector seeders.
class UnmuteIds {
  // Goals
  static const String root = 'pg_unmute';
  static const String w1 = 'pg_unmute_w1';
  static const String w2 = 'pg_unmute_w2';
  static const String w3 = 'pg_unmute_w3';

  // Week 1 day containers
  static const String w1d1 = 'pg_unmute_w1d1';
  static const String w1d2 = 'pg_unmute_w1d2';
  static const String w1d3 = 'pg_unmute_w1d3';
  static const String w1d4 = 'pg_unmute_w1d4';
  static const String w1d5 = 'pg_unmute_w1d5';
  static const String w1d6 = 'pg_unmute_w1d6';
  static const String w1d7 = 'pg_unmute_w1d7';

  // Week 2 day containers
  static const String w2d1 = 'pg_unmute_w2d1';
  static const String w2d2 = 'pg_unmute_w2d2';
  static const String w2d3 = 'pg_unmute_w2d3';
  static const String w2d4 = 'pg_unmute_w2d4';
  static const String w2d5 = 'pg_unmute_w2d5';
  static const String w2d6 = 'pg_unmute_w2d6';
  static const String w2d7 = 'pg_unmute_w2d7';

  // Week 3 day containers
  static const String w3d1 = 'pg_unmute_w3d1';
  static const String w3d2 = 'pg_unmute_w3d2';
  static const String w3d3 = 'pg_unmute_w3d3';
  static const String w3d4 = 'pg_unmute_w3d4';
  static const String w3d5 = 'pg_unmute_w3d5';
  static const String w3d6 = 'pg_unmute_w3d6';
  static const String w3d7 = 'pg_unmute_w3d7';

  // Premade Habits (existing)
  static const String habitJournal = 'premade_habit_journal';
  static const String habitCompliment = 'premade_habit_compliment';
  static const String habitMeaningfulConversation =
      'premade_habit_meaningful_conversation';

  // Habit Connectors
  static const String connectorW1Journal = 'pgc_unmute_w1_journal';
  static const String connectorW1d4Compliment = 'pgc_unmute_w1d4_compliment';
  static const String connectorW2Conversation = 'pgc_unmute_w2_conversation';

  // Infocards
  static const String icW1Voice = 'ic_unmute_w1_voice';
  static const String icW1d3Pace = 'ic_unmute_w1d3_pace';
  static const String icW2Approach = 'ic_unmute_w2_approach';
  static const String icW2d4Listening = 'ic_unmute_w2d4_listening';
  static const String icW3Followup = 'ic_unmute_w3_followup';
  static const String icW3d2Disclosure = 'ic_unmute_w3d2_disclosure';

  // Guided Journals
  static const String journalW1Voice = 'qs_unmute_w1_voice';
  static const String journalW2Initiation = 'qs_unmute_w2_initiation';
  static const String journalW3Reflection = 'qs_unmute_w3_reflection';

  // Journal Connectors
  static const String journalConnectorW1 = 'pggj_unmute_w1_voice';
  static const String journalConnectorW2 = 'pggj_unmute_w2_initiation';
  static const String journalConnectorW3 = 'pggj_unmute_w3_reflection';

  // Dungeons
  static const String dungeonSilence = 'pd_unmute_silence';
  static const String dungeonWall = 'pd_unmute_wall';
  static const String dungeonKept = 'pd_unmute_kept';

  // Dungeon Encounters
  static const String encounterSilence = 'pde_unmute_silence_e1';
  static const String encounterWall = 'pde_unmute_wall_e1';
  static const String encounterKept = 'pde_unmute_kept_e1';

  // Dungeon Monsters
  // The Silence (W1)
  static const String dmSilenceMagicBeast = 'pdm_unmute_silence_magic_beast';
  static const String dmSilenceFlying = 'pdm_unmute_silence_flying';
  static const String dmSilenceBoss = 'pdm_unmute_silence_boss';
  // The Three-Second Wall (W2)
  static const String dmWallBrawler = 'pdm_unmute_wall_brawler';
  static const String dmWallMagicBeast = 'pdm_unmute_wall_magic_beast';
  static const String dmWallShaman = 'pdm_unmute_wall_shaman';
  static const String dmWallBoss = 'pdm_unmute_wall_boss';
  // The Silence You Kept (W3)
  static const String dmKeptMagicBeast = 'pdm_unmute_kept_magic_beast';
  static const String dmKeptFlying = 'pdm_unmute_kept_flying';
  static const String dmKeptShaman = 'pdm_unmute_kept_shaman';
  static const String dmKeptBoss = 'pdm_unmute_kept_boss';

  // Dungeon Required Habits
  // The Silence (W1)
  static const String drhSilenceJournal = 'pdrh_unmute_silence_journal';
  static const String drhSilenceCompliment = 'pdrh_unmute_silence_compliment';
  // The Three-Second Wall (W2)
  static const String drhWallJournal = 'pdrh_unmute_wall_journal';
  static const String drhWallCompliment = 'pdrh_unmute_wall_compliment';
  static const String drhWallConversation = 'pdrh_unmute_wall_conversation';
  // The Silence You Kept (W3)
  static const String drhKeptJournal = 'pdrh_unmute_kept_journal';
  static const String drhKeptCompliment = 'pdrh_unmute_kept_compliment';
  static const String drhKeptConversation = 'pdrh_unmute_kept_conversation';
}
