using Scope.Domain.Entities.TimePeriods;

namespace Scope.Infrastructure.Entities.TimePeriods;

// Global entity shared across all users, no owner. Acts as a date
// container for a day, week, month or year.
public class TimePeriodEntity : BaseEntity
{
    public required DateTime TimeValue { get; set; }
    public required TimePeriodType TimePeriodType { get; set; }
}
