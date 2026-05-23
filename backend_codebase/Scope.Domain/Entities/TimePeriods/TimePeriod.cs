namespace Scope.Domain.Entities.TimePeriods;

public enum TimePeriodType
{
    Day = 1,
    Week = 2,
    Month = 3,
    Year = 4,
}

// Global entity shared across all users, no owner. Acts as a date
// container for a day, week, month or year.
public class TimePeriod : BaseModel
{
    public required DateTime TimeValue { get; set; }
    public required TimePeriodType TimePeriodType { get; set; }
}
