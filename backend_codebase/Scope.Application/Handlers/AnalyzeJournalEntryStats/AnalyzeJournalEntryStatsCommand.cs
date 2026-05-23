using MediatR;

namespace Scope.Application.Handlers.AnalyzeJournalEntryStats;

public record AnalyzeJournalEntryStatsCommand : IRequest<AnalyzeJournalEntryStatsResult>
{
    public required string UserId { get; init; }
    public required string JournalEntryId { get; init; }
    public required string Headline { get; init; }
    public required string Content { get; init; }
}

public enum JournalStatAnalysisOutcome
{
    Scored = 0,
    NoRelevantStatChanges = 1,
}

public record AnalyzeJournalEntryStatsResult
{
    public int? GainedStrength { get; init; }
    public int? GainedIntelligence { get; init; }
    public int? GainedSocial { get; init; }
    public int? GainedVitality { get; init; }
    public int? GainedClarity { get; init; }
    public int? GainedCharisma { get; init; }
    public int? GainedWillpower { get; init; }
    public required DateTime AiAnalyzedAtUtc { get; init; }
    public required JournalStatAnalysisOutcome Outcome { get; init; }
    public required int TotalNetChange { get; init; }
}
