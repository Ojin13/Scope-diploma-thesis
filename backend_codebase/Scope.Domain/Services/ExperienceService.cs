namespace Scope.Domain.Services;

// Formulas must stay in sync with the Flutter client side.
public static class ExperienceService
{
    // Threshold for level N is LevelBaseXp * N.
    public const int LevelBaseXp = 50;

    public static int CalculateLevelFromExperience(int totalExperience)
    {
        if (totalExperience <= 0)
        {
            return 1;
        }

        var discriminant = 1.0 + (8.0 * totalExperience / LevelBaseXp);
        var level = (int)((1.0 + Math.Sqrt(discriminant)) / 2.0);

        return Math.Max(1, level);
    }
}
