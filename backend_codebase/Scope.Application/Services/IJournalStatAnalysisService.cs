namespace Scope.Application.Services;

public interface IJournalStatAnalysisService
{
    Task<JournalStatAnalysisResult> AnalyzeAsync(
        string userId,
        string journalEntryId,
        string headline,
        string content,
        CancellationToken cancellationToken
    );
}

public record JournalStatAnalysisResult
{
    public required int Strength { get; init; }
    public required int Intelligence { get; init; }
    public required int Social { get; init; }
    public required int Vitality { get; init; }
    public required int Clarity { get; init; }
    public required int Charisma { get; init; }
    public required int Willpower { get; init; }
    public required bool IsRateable { get; init; }
    public required int TotalNetChange { get; init; }
    public int? PromptTokens { get; init; }
    public int? ResponseTokens { get; init; }
    public int? TotalTokens { get; init; }
}
