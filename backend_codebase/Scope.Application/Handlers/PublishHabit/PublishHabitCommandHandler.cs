using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Application.Validators;
using Scope.Domain;
using Scope.Domain.Entities.Habits;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.PublishHabit;

public class PublishHabitCommandHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    ILogger<PublishHabitCommandHandler> logger
) : IRequestHandler<PublishHabitCommand, PublishHabitResult>
{
    public async Task<PublishHabitResult> Handle(
        PublishHabitCommand request,
        CancellationToken cancellationToken
    )
    {
        if (currentUserService.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot publish habit for another user",
                403,
                ErrorCodes.Forbidden
            );
        }

        HabitStatValidator.Validate(
            request.IsBadHabit,
            request.StatStrength,
            request.StatIntelligence,
            request.StatSocial,
            request.StatVitality,
            request.StatClarity,
            request.StatCharisma,
            request.StatWillpower
        );

        var premadeHabitId = Guid.NewGuid().ToString();

        string unitIdForPremadeHabit;

        if (request.HabitUnit.IsGlobal)
        {
            // Reuse the existing global unit.
            unitIdForPremadeHabit = request.HabitUnit.Id;
        }
        else
        {
            // Custom unit, create a new template unit for this premade habit.
            var newUnitId = Guid.NewGuid().ToString();
            var newUnit = new HabitUnit
            {
                Id = newUnitId,
                Name = request.HabitUnit.Name,
                UnitType = request.HabitUnit.UnitType,
                IsGlobal = false,
                IsArchived = false,
                IsTemplate = true,
                IsClonedFromPremade = false,
                UserId = null,
                CreatedAt = DateTime.UtcNow,
                UpdatedAt = DateTime.UtcNow,
                IsDeleted = false,
            };

            await unitOfWork.HabitUnits.AddAsync(newUnit);
            unitIdForPremadeHabit = newUnitId;
        }

        // New interval template for this premade habit.
        var newIntervalId = Guid.NewGuid().ToString();

        var newInterval = new HabitInterval
        {
            Id = newIntervalId,
            GoalIntervalType = request.HabitInterval.GoalIntervalType,
            ShowHabitIntervalType = request.HabitInterval.ShowHabitIntervalType,
            ShowHabitOnDays = request.HabitInterval.ShowHabitOnDays,
            CompletionGoal = request.HabitInterval.CompletionGoal,
            HabitUnitId = unitIdForPremadeHabit,
            GoalUnitId = unitIdForPremadeHabit,
            StartDate = DateTime.UtcNow,
            EndDate = null,
            IsGlobal = false,
            IsTemplate = true,
            UserId = null,
            HabitId = null,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

        await unitOfWork.HabitIntervals.AddAsync(newInterval);

        var premadeHabit = new PremadeHabit
        {
            Id = premadeHabitId,
            Name = request.HabitName,
            Description = request.Description,
            IsBadHabit = request.IsBadHabit,
            AcceptedUnitType = request.HabitUnit.UnitType,
            UnitId = unitIdForPremadeHabit,
            IntervalId = newIntervalId,
            CategoryType = request.CategoryType,
            IconCode = request.IconCode,
            NumberOfUsers = 0,
            IsArchived = false,
            IsGoalExclusive = false,
            AuthorId = request.UserId,
            StatStrength = request.StatStrength,
            StatIntelligence = request.StatIntelligence,
            StatSocial = request.StatSocial,
            StatVitality = request.StatVitality,
            StatClarity = request.StatClarity,
            StatCharisma = request.StatCharisma,
            StatWillpower = request.StatWillpower,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

        await unitOfWork.PremadeHabits.AddAsync(premadeHabit);

        await unitOfWork.CompleteAsync();

        logger.LogInformation(
            "Published custom premade habit {PremadeHabitId} by user {UserId}",
            premadeHabitId,
            request.UserId
        );

        return new PublishHabitResult { PremadeHabitId = premadeHabitId };
    }
}
