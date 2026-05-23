namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.Awakening;

// Mirrors the Flutter AwakeningIds class.
public static class AwakeningIds
{
    // Goals
    public const string Root = "pg_awakening";
    public const string W1 = "pg_awakening_w1";
    public const string W2 = "pg_awakening_w2";

    // Week 1 day containers
    public const string W1D1 = "pg_awakening_w1d1";
    public const string W1D2 = "pg_awakening_w1d2";
    public const string W1D3 = "pg_awakening_w1d3";
    public const string W1D4 = "pg_awakening_w1d4";
    public const string W1D5 = "pg_awakening_w1d5";
    public const string W1D6 = "pg_awakening_w1d6";
    public const string W1D7 = "pg_awakening_w1d7";

    // Week 2 day containers
    public const string W2D1 = "pg_awakening_w2d1";
    public const string W2D2 = "pg_awakening_w2d2";
    public const string W2D3 = "pg_awakening_w2d3";
    public const string W2D4 = "pg_awakening_w2d4";
    public const string W2D5 = "pg_awakening_w2d5";
    public const string W2D6 = "pg_awakening_w2d6";
    public const string W2D7 = "pg_awakening_w2d7";

    // Premade Habits (existing)
    public const string HabitJournal = "premade_habit_journal";
    public const string HabitDrinkWater = "premade_habit_drink_water";
    public const string HabitStretching = "premade_habit_stretching";

    // Habit Connectors
    public const string ConnectorW1Journal = "pgc_awakening_w1_journal";
    public const string ConnectorW1D2Water = "pgc_awakening_w1d2_water";
    public const string ConnectorW2Stretching = "pgc_awakening_w2_stretching";

    // Infocards
    public const string IcW1SmallActions = "ic_awakening_w1_small_actions";
    public const string IcW1D3Attention = "ic_awakening_w1d3_attention";
    public const string IcW1D4Connection = "ic_awakening_w1d4_connection";
    public const string IcW1D5Emotions = "ic_awakening_w1d5_emotions";
    public const string IcW2Compound = "ic_awakening_w2_compound";
    public const string IcW2D2Movement = "ic_awakening_w2d2_movement";
    public const string IcW2D5Starting = "ic_awakening_w2d5_starting";

    // Guided Journals
    public const string JournalW1CheckIn = "qs_awakening_w1_checkin";
    public const string JournalW2RoadAhead = "qs_awakening_w2_road_ahead";

    // Journal Connectors
    public const string JournalConnectorW1 = "pggj_awakening_w1_checkin";
    public const string JournalConnectorW2 = "pggj_awakening_w2_road_ahead";

    // Dungeons
    public const string DungeonFog = "pd_awakening_fog";
    public const string DungeonHaze = "pd_awakening_haze";

    // Dungeon Encounters
    public const string EncounterFog = "pde_awakening_fog_e1";
    public const string EncounterHaze = "pde_awakening_haze_e1";

    // Dungeon Monsters
    public const string DmFogFlying = "pdm_awakening_fog_flying";
    public const string DmFogBrawler = "pdm_awakening_fog_brawler";
    public const string DmFogBoss = "pdm_awakening_fog_boss";
    public const string DmHazeBrawler = "pdm_awakening_haze_brawler";
    public const string DmHazeMagicBeast = "pdm_awakening_haze_magic_beast";
    public const string DmHazeFlying = "pdm_awakening_haze_flying";
    public const string DmHazeBoss = "pdm_awakening_haze_boss";

    // Dungeon Required Habits
    public const string DrhFogJournal = "pdrh_awakening_fog_journal";
    public const string DrhFogWater = "pdrh_awakening_fog_water";
    public const string DrhHazeJournal = "pdrh_awakening_haze_journal";
    public const string DrhHazeWater = "pdrh_awakening_haze_water";
    public const string DrhHazeStretching = "pdrh_awakening_haze_stretching";
}
