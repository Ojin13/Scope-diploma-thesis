using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Journal;

namespace Scope.Infrastructure.Entities.Journal;

public class GuidedJournalQuestionSetEntity : BaseEntity
{
    [MaxLength(512)]
    public required string Name { get; set; }

    [MaxLength(2048)]
    public string? Description { get; set; }

    [MaxLength(65536)]
    public required string Questions { get; set; }

    [MaxLength(1024)]
    public string? ImagePath { get; set; }

    [MaxLength(1024)]
    public string? TargetedTimePeriodTypes { get; set; }

    public bool IsForPlanning { get; set; }
    public bool IsForReflection { get; set; }
    public RetrospectionCategory? RetrospectionCategory { get; set; }
}
