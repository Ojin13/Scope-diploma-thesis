using Scope.Application.DataContracts.Interfaces;

namespace Scope.Application.DataContracts;

public record HabitCompletionLogData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string HabitId { get; init; }
    public required string UnitId { get; init; }
    public required string IntervalId { get; init; }
    public required DateTime LogTime { get; init; }
    public required double LogValue { get; init; }
    public string? LogNote { get; init; }
    public required int GainedExperience { get; init; }
    public int? GainedStrength { get; init; }
    public int? GainedIntelligence { get; init; }
    public int? GainedSocial { get; init; }
    public int? GainedVitality { get; init; }
    public int? GainedClarity { get; init; }
    public int? GainedCharisma { get; init; }
    public int? GainedWillpower { get; init; }
    public required int LogPrice { get; init; }
    public bool WonTimerBattle { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
