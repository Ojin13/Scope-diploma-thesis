namespace Scope.Api.DTO.Journal;

public record AnalyzeJournalEntryStatsRequestDto
{
    public required string Headline { get; init; }
    public required string Content { get; init; }
}
