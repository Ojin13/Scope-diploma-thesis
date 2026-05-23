namespace Scope.Domain.Entities.Habits;

public class PremadeHabit : BaseModel
{
    public required string Name { get; set; }
    public required string Description { get; set; }
    public required bool IsBadHabit { get; set; }
    public required UnitType AcceptedUnitType { get; set; }
    public required string UnitId { get; set; }
    public required string IntervalId { get; set; }
    public required HabitCategoryType CategoryType { get; set; }
    public required string IconCode { get; set; }
    public string? BannerImageLocalPath { get; set; }
    public string? CustomBannerImageFilename { get; set; }
    public required int NumberOfUsers { get; set; }
    public required bool IsArchived { get; set; }
    public required bool IsGoalExclusive { get; set; }
    public string? AuthorId { get; set; }
    public int? StatStrength { get; set; }
    public int? StatIntelligence { get; set; }
    public int? StatSocial { get; set; }
    public int? StatVitality { get; set; }
    public int? StatClarity { get; set; }
    public int? StatCharisma { get; set; }
    public int? StatWillpower { get; set; }
}
