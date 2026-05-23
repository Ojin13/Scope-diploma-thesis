using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;

namespace Scope.Application.Handlers.GetPremadeHabitById;

public class GetPremadeHabitByIdQueryHandler(
    IUnitOfWork unitOfWork,
    ILogger<GetPremadeHabitByIdQueryHandler> logger
) : IRequestHandler<GetPremadeHabitByIdQuery, PremadeHabitResult?>
{
    public async Task<PremadeHabitResult?> Handle(
        GetPremadeHabitByIdQuery request,
        CancellationToken cancellationToken
    )
    {
        var premadeHabit = await unitOfWork.PremadeHabits.GetByIdAsync(request.PremadeHabitId);

        if (premadeHabit == null)
        {
            return null;
        }

        var unit = await unitOfWork.HabitUnits.GetByIdAsync(premadeHabit.UnitId);
        var interval = await unitOfWork.HabitIntervals.GetByIdAsync(premadeHabit.IntervalId);

        if (unit == null || interval == null)
        {
            return null;
        }

        logger.LogInformation("Retrieved premade habit {PremadeHabitId}", request.PremadeHabitId);

        return new PremadeHabitResult
        {
            PremadeHabit = premadeHabit,
            Unit = unit,
            Interval = interval,
        };
    }
}
