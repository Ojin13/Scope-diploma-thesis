using System.ComponentModel.DataAnnotations;
using Scope.Infrastructure.Entities.TimePeriods;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Goals;

public class InfocardEntity : BaseEntity
{
    public required string UserId { get; set; }

    [MaxLength(2048)]
    public required string Name { get; set; }

    [MaxLength(65536)]
    public required string Content { get; set; }

    public bool IsRead { get; set; }
    public required string TimePeriodId { get; set; }
    public required string GoalId { get; set; }

    [MaxLength(1024)]
    public string? ImagePath { get; set; }

    public int SortOrder { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual TimePeriodEntity? TimePeriod { get; set; }
    public virtual GoalEntity? Goal { get; set; }
}
