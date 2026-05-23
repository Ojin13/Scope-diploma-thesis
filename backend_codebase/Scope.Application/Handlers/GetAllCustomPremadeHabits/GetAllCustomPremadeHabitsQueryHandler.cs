using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;

namespace Scope.Application.Handlers.GetAllCustomPremadeHabits;

public class GetAllCustomPremadeHabitsQueryHandler(
    IUnitOfWork unitOfWork,
    ILogger<GetAllCustomPremadeHabitsQueryHandler> logger
) : IRequestHandler<GetAllCustomPremadeHabitsQuery, GetAllCustomPremadeHabitsResult>
{
    public async Task<GetAllCustomPremadeHabitsResult> Handle(
        GetAllCustomPremadeHabitsQuery request,
        CancellationToken cancellationToken
    )
    {
        // All custom premade habits, meaning the ones with a non null AuthorId.
        var customHabits = await unitOfWork.PremadeHabits.GetAllCustomAsync();

        if (!customHabits.Any())
        {
            return new GetAllCustomPremadeHabitsResult
            {
                Habits = new List<CustomPremadeHabitData>(),
            };
        }

        var unitIds = customHabits.Select(h => h.UnitId).Distinct().ToList();
        var intervalIds = customHabits.Select(h => h.IntervalId).Distinct().ToList();

        var units = await unitOfWork.HabitUnits.GetByIdsAsync(unitIds);
        var intervals = await unitOfWork.HabitIntervals.GetByIdsAsync(intervalIds);

        var unitsById = units.ToDictionary(u => u.Id);
        var intervalsById = intervals.ToDictionary(i => i.Id);

        var result = new List<CustomPremadeHabitData>();

        foreach (var habit in customHabits)
        {
            if (
                !unitsById.TryGetValue(habit.UnitId, out var unit)
                || !intervalsById.TryGetValue(habit.IntervalId, out var interval)
            )
            {
                continue;
            }

            result.Add(
                new CustomPremadeHabitData
                {
                    Id = habit.Id,
                    Name = habit.Name,
                    Description = habit.Description,
                    IsBadHabit = habit.IsBadHabit,
                    AcceptedUnitType = habit.AcceptedUnitType,
                    UnitId = habit.UnitId,
                    IntervalId = habit.IntervalId,
                    CategoryType = habit.CategoryType,
                    IconCode = habit.IconCode,
                    CustomBannerImageFilename = habit.CustomBannerImageFilename,
                    NumberOfUsers = habit.NumberOfUsers,
                    AuthorId = habit.AuthorId!,
                    StatStrength = habit.StatStrength,
                    StatIntelligence = habit.StatIntelligence,
                    StatSocial = habit.StatSocial,
                    StatVitality = habit.StatVitality,
                    StatClarity = habit.StatClarity,
                    StatCharisma = habit.StatCharisma,
                    StatWillpower = habit.StatWillpower,
                    CreatedAt = habit.CreatedAt,
                    UpdatedAt = habit.UpdatedAt,
                    IsDeleted = habit.IsDeleted,
                    Unit = new CustomPremadeHabitUnitData
                    {
                        Id = unit.Id,
                        Name = unit.Name,
                        UnitType = unit.UnitType,
                        IsGlobal = unit.IsGlobal,
                        IsArchived = unit.IsArchived,
                        IsTemplate = unit.IsTemplate,
                        IsClonedFromPremade = unit.IsClonedFromPremade,
                        CreatedAt = unit.CreatedAt,
                        UpdatedAt = unit.UpdatedAt,
                        IsDeleted = unit.IsDeleted,
                    },
                    Interval = new CustomPremadeHabitIntervalData
                    {
                        Id = interval.Id,
                        HabitId = interval.HabitId,
                        GoalIntervalType = interval.GoalIntervalType,
                        ShowHabitIntervalType = interval.ShowHabitIntervalType,
                        ShowHabitOnDays = interval.ShowHabitOnDays,
                        StartDate = interval.StartDate,
                        EndDate = interval.EndDate,
                        CompletionGoal = interval.CompletionGoal,
                        IsGlobal = interval.IsGlobal,
                        HabitUnitId = interval.HabitUnitId,
                        GoalUnitId = interval.GoalUnitId,
                        IsTemplate = interval.IsTemplate,
                        CreatedAt = interval.CreatedAt,
                        UpdatedAt = interval.UpdatedAt,
                        IsDeleted = interval.IsDeleted,
                    },
                }
            );
        }

        logger.LogInformation("Retrieved {Count} custom premade habits", result.Count);

        return new GetAllCustomPremadeHabitsResult { Habits = result };
    }
}
