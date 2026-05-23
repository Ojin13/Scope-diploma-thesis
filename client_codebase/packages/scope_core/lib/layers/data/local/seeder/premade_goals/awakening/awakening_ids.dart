// Shared ids for the Awakening premade goal. Used across the goal,
// task, infocard, dungeon, journal, and connector seeders.
class AwakeningIds {
  // Goals
  static const String root = 'pg_awakening';
  static const String w1 = 'pg_awakening_w1';
  static const String w2 = 'pg_awakening_w2';

  // Week 1 day containers
  static const String w1d1 = 'pg_awakening_w1d1';
  static const String w1d2 = 'pg_awakening_w1d2';
  static const String w1d3 = 'pg_awakening_w1d3';
  static const String w1d4 = 'pg_awakening_w1d4';
  static const String w1d5 = 'pg_awakening_w1d5';
  static const String w1d6 = 'pg_awakening_w1d6';
  static const String w1d7 = 'pg_awakening_w1d7';

  // Week 2 day containers
  static const String w2d1 = 'pg_awakening_w2d1';
  static const String w2d2 = 'pg_awakening_w2d2';
  static const String w2d3 = 'pg_awakening_w2d3';
  static const String w2d4 = 'pg_awakening_w2d4';
  static const String w2d5 = 'pg_awakening_w2d5';
  static const String w2d6 = 'pg_awakening_w2d6';
  static const String w2d7 = 'pg_awakening_w2d7';

  // Premade Habits (existing)
  static const String habitJournal = 'premade_habit_journal';
  static const String habitDrinkWater = 'premade_habit_drink_water';
  static const String habitStretching = 'premade_habit_stretching';

  // Habit Connectors
  static const String connectorW1Journal = 'pgc_awakening_w1_journal';
  static const String connectorW1d2Water = 'pgc_awakening_w1d2_water';
  static const String connectorW2Stretching = 'pgc_awakening_w2_stretching';

  // Infocards
  static const String icW1SmallActions = 'ic_awakening_w1_small_actions';
  static const String icW1d3Attention = 'ic_awakening_w1d3_attention';
  static const String icW1d4Connection = 'ic_awakening_w1d4_connection';
  static const String icW1d5Emotions = 'ic_awakening_w1d5_emotions';
  static const String icW2Compound = 'ic_awakening_w2_compound';
  static const String icW2d2Movement = 'ic_awakening_w2d2_movement';
  static const String icW2d5Starting = 'ic_awakening_w2d5_starting';

  // Guided Journals
  static const String journalW1CheckIn = 'qs_awakening_w1_checkin';
  static const String journalW2RoadAhead = 'qs_awakening_w2_road_ahead';

  // Journal Connectors
  static const String journalConnectorW1 = 'pggj_awakening_w1_checkin';
  static const String journalConnectorW2 = 'pggj_awakening_w2_road_ahead';

  // Dungeons
  static const String dungeonFog = 'pd_awakening_fog';
  static const String dungeonHaze = 'pd_awakening_haze';

  // Dungeon Encounters
  static const String encounterFog = 'pde_awakening_fog_e1';
  static const String encounterHaze = 'pde_awakening_haze_e1';

  // Dungeon Monsters
  static const String dmFogFlying = 'pdm_awakening_fog_flying';
  static const String dmFogBrawler = 'pdm_awakening_fog_brawler';
  static const String dmFogBoss = 'pdm_awakening_fog_boss';
  static const String dmHazeBrawler = 'pdm_awakening_haze_brawler';
  static const String dmHazeMagicBeast = 'pdm_awakening_haze_magic_beast';
  static const String dmHazeFlying = 'pdm_awakening_haze_flying';
  static const String dmHazeBoss = 'pdm_awakening_haze_boss';

  // Dungeon Required Habits
  static const String drhFogJournal = 'pdrh_awakening_fog_journal';
  static const String drhFogWater = 'pdrh_awakening_fog_water';
  static const String drhHazeJournal = 'pdrh_awakening_haze_journal';
  static const String drhHazeWater = 'pdrh_awakening_haze_water';
  static const String drhHazeStretching = 'pdrh_awakening_haze_stretching';
}
