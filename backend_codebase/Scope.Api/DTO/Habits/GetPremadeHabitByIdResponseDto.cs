using Scope.Application.DataContracts;

namespace Scope.Api.DTO.Habits;

public record GetPremadeHabitByIdResponseDto
{
    public required PremadeHabitData PremadeHabit { get; init; }
    public required HabitUnitData Unit { get; init; }
    public required HabitIntervalData Interval { get; init; }
}
