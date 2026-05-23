using MediatR;
using Scope.Domain.Entities.Habits;

namespace Scope.Application.Handlers.GetPremadeHabitById;

public record GetPremadeHabitByIdQuery : IRequest<PremadeHabitResult?>
{
    public required string PremadeHabitId { get; init; }
}

public record PremadeHabitResult
{
    public required PremadeHabit PremadeHabit { get; init; }
    public required HabitUnit Unit { get; init; }
    public required HabitInterval Interval { get; init; }
}
