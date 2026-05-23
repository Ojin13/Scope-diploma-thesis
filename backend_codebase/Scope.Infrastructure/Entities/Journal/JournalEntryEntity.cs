using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Journal;
using Scope.Infrastructure.Entities.Goals;
using Scope.Infrastructure.Entities.TimePeriods;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Journal;

public class JournalEntryEntity : BaseEntity
{
    public required string UserId { get; set; }

    [MaxLength(4096)]
    public required string Headline { get; set; }

    [MaxLength(65536)]
    public required string Content { get; set; }

    public required string TimePeriodId { get; set; }

    public JournalEntryPurpose Purpose { get; set; }

    [MaxLength(128)]
    public string? GuidedJournalQuestionSetId { get; set; }

    public int? GainedStrength { get; set; }
    public int? GainedIntelligence { get; set; }
    public int? GainedSocial { get; set; }
    public int? GainedVitality { get; set; }
    public int? GainedClarity { get; set; }
    public int? GainedCharisma { get; set; }
    public int? GainedWillpower { get; set; }
    public DateTime? AiAnalyzedAtUtc { get; set; }

    public string? GoalId { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual TimePeriodEntity? TimePeriod { get; set; }
    public virtual GoalEntity? Goal { get; set; }
    public virtual GuidedJournalQuestionSetEntity? GuidedJournalQuestionSet { get; set; }
}
