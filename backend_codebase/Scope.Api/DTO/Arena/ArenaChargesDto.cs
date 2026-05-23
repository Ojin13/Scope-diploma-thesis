namespace Scope.Api.DTO.Arena;

public record ArenaChargesDto
{
    public required int Free { get; init; }
    public required int Purchased { get; init; }
    public required int Used { get; init; }
    public required int Available { get; init; }
    public required bool HasJournalEntryToday { get; init; }
}
