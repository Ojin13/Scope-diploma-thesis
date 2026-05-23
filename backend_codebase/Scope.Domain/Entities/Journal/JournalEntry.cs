namespace Scope.Domain.Entities.Journal;

public enum JournalEntryPurpose
{
    NormalWrite = 0,
    Plan = 1,
    Retrospection = 2,
}

public class JournalEntry : BaseModel
{
    public required string UserId { get; set; }
    public required string Headline { get; set; }
    public required string Content { get; set; }
    public required string TimePeriodId { get; set; }
    public JournalEntryPurpose Purpose { get; set; } = JournalEntryPurpose.NormalWrite;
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
}
