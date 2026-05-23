namespace Scope.Domain.Entities.Achievements;

// Must stay in sync with the Dart enum on the client, same values and
// same order. Achievements are not synced, they ship with the app, so
// any drift here will quietly break category assignments.
public enum AchievementCategory
{
    Stats = 0,
    Tasks = 1,
    Habits = 2,
    Goals = 3,
    Battle = 4,
    Arena = 5,
    Dungeons = 6,
    Quests = 7,
    Journal = 8,
    Soldiers = 9,
    Misc = 10,
}
