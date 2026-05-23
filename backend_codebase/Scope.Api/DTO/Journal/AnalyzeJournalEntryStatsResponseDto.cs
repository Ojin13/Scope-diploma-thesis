using Scope.Application.Handlers.AnalyzeJournalEntryStats;

namespace Scope.Api.DTO.Journal;

public record AnalyzeJournalEntryStatsResponseDto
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
