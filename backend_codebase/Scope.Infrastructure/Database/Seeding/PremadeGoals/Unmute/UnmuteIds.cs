namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.Unmute;

// Mirrors the Flutter UnmuteIds class.
public static class UnmuteIds
{
    // Goals
    public const string Root = "pg_unmute";
    public const string W1 = "pg_unmute_w1";
    public const string W2 = "pg_unmute_w2";
    public const string W3 = "pg_unmute_w3";

    // Week 1 day containers
    public const string W1D1 = "pg_unmute_w1d1";
    public const string W1D2 = "pg_unmute_w1d2";
    public const string W1D3 = "pg_unmute_w1d3";
    public const string W1D4 = "pg_unmute_w1d4";
    public const string W1D5 = "pg_unmute_w1d5";
    public const string W1D6 = "pg_unmute_w1d6";
    public const string W1D7 = "pg_unmute_w1d7";

    // Week 2 day containers
    public const string W2D1 = "pg_unmute_w2d1";
    public const string W2D2 = "pg_unmute_w2d2";
    public const string W2D3 = "pg_unmute_w2d3";
    public const string W2D4 = "pg_unmute_w2d4";
    public const string W2D5 = "pg_unmute_w2d5";
    public const string W2D6 = "pg_unmute_w2d6";
    public const string W2D7 = "pg_unmute_w2d7";

    // Week 3 day containers
    public const string W3D1 = "pg_unmute_w3d1";
    public const string W3D2 = "pg_unmute_w3d2";
    public const string W3D3 = "pg_unmute_w3d3";
    public const string W3D4 = "pg_unmute_w3d4";
    public const string W3D5 = "pg_unmute_w3d5";
    public const string W3D6 = "pg_unmute_w3d6";
    public const string W3D7 = "pg_unmute_w3d7";

    // Premade Habits (existing)
    public const string HabitJournal = "premade_habit_journal";
    public const string HabitCompliment = "premade_habit_compliment";
    public const string HabitMeaningfulConversation = "premade_habit_meaningful_conversation";

    // Habit Connectors
    public const string ConnectorW1Journal = "pgc_unmute_w1_journal";
    public const string ConnectorW1D4Compliment = "pgc_unmute_w1d4_compliment";
    public const string ConnectorW2Conversation = "pgc_unmute_w2_conversation";

    // Infocards
    public const string IcW1Voice = "ic_unmute_w1_voice";
    public const string IcW1D3Pace = "ic_unmute_w1d3_pace";
    public const string IcW2Approach = "ic_unmute_w2_approach";
    public const string IcW2D4Listening = "ic_unmute_w2d4_listening";
    public const string IcW3Followup = "ic_unmute_w3_followup";
    public const string IcW3D2Disclosure = "ic_unmute_w3d2_disclosure";

    // Guided Journals
    public const string JournalW1Voice = "qs_unmute_w1_voice";
    public const string JournalW2Initiation = "qs_unmute_w2_initiation";
    public const string JournalW3Reflection = "qs_unmute_w3_reflection";

    // Journal Connectors
    public const string JournalConnectorW1 = "pggj_unmute_w1_voice";
    public const string JournalConnectorW2 = "pggj_unmute_w2_initiation";
    public const string JournalConnectorW3 = "pggj_unmute_w3_reflection";

    // Dungeons
    public const string DungeonSilence = "pd_unmute_silence";
    public const string DungeonWall = "pd_unmute_wall";
    public const string DungeonKept = "pd_unmute_kept";

    // Dungeon Encounters
    public const string EncounterSilence = "pde_unmute_silence_e1";
    public const string EncounterWall = "pde_unmute_wall_e1";
    public const string EncounterKept = "pde_unmute_kept_e1";

    // Dungeon Monsters
    // The Silence (W1)
    public const string DmSilenceMagicBeast = "pdm_unmute_silence_magic_beast";
    public const string DmSilenceFlying = "pdm_unmute_silence_flying";
    public const string DmSilenceBoss = "pdm_unmute_silence_boss";

    // The Three-Second Wall (W2)
    public const string DmWallBrawler = "pdm_unmute_wall_brawler";
    public const string DmWallMagicBeast = "pdm_unmute_wall_magic_beast";
    public const string DmWallShaman = "pdm_unmute_wall_shaman";
    public const string DmWallBoss = "pdm_unmute_wall_boss";

    // The Silence You Kept (W3)
    public const string DmKeptMagicBeast = "pdm_unmute_kept_magic_beast";
    public const string DmKeptFlying = "pdm_unmute_kept_flying";
    public const string DmKeptShaman = "pdm_unmute_kept_shaman";
    public const string DmKeptBoss = "pdm_unmute_kept_boss";

    // Dungeon Required Habits
    // The Silence (W1)
    public const string DrhSilenceJournal = "pdrh_unmute_silence_journal";
    public const string DrhSilenceCompliment = "pdrh_unmute_silence_compliment";

    // The Three-Second Wall (W2)
    public const string DrhWallJournal = "pdrh_unmute_wall_journal";
    public const string DrhWallCompliment = "pdrh_unmute_wall_compliment";
    public const string DrhWallConversation = "pdrh_unmute_wall_conversation";

    // The Silence You Kept (W3)
    public const string DrhKeptJournal = "pdrh_unmute_kept_journal";
    public const string DrhKeptCompliment = "pdrh_unmute_kept_compliment";
    public const string DrhKeptConversation = "pdrh_unmute_kept_conversation";
}
