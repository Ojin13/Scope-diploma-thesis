namespace Scope.Domain.Entities.Habits;

public class Habit : BaseModel
{
    public required string UserId { get; set; }
    public required string Name { get; set; }
    public required string Description { get; set; }
    public required bool IsBadHabit { get; set; }
    public string? PremadeHabitId { get; set; }
    public required bool IsPublished { get; set; }
    public required string UnitId { get; set; }
    public required HabitCategoryType CategoryType { get; set; }
    public required string IconCode { get; set; }
    public required DateTime StartDate { get; set; }
    public DateTime? EndDate { get; set; }
    public int? StatStrength { get; set; }
    public int? StatIntelligence { get; set; }
    public int? StatSocial { get; set; }
    public int? StatVitality { get; set; }
    public int? StatClarity { get; set; }
    public int? StatCharisma { get; set; }
    public int? StatWillpower { get; set; }
    public int? ReminderMinuteOfDay { get; set; }
}
