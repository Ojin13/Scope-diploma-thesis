using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Application.Validators;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.UpdatePublishedHabit;

public class UpdatePublishedHabitCommandHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    ILogger<UpdatePublishedHabitCommandHandler> logger
) : IRequestHandler<UpdatePublishedHabitCommand, UpdatePublishedHabitResult>
{
    public async Task<UpdatePublishedHabitResult> Handle(
        UpdatePublishedHabitCommand request,
        CancellationToken cancellationToken
    )
    {
        // Verify authenticated user matches request
        if (currentUserService.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot update published habit for another user",
                403,
                ErrorCodes.Forbidden
            );
        }

        // Fetch the premade habit
        var premadeHabit = await unitOfWork.PremadeHabits.GetByIdAsync(request.PremadeHabitId);

        if (premadeHabit == null)
        {
            throw new DomainException(
                "Premade habit not found",
                404,
                ErrorCodes.PremadeHabitNotFound
            );
        }

        // Verify the current user is the author
        if (premadeHabit.AuthorId != request.UserId)
        {
            throw new DomainException(
                "Only the author can update this habit",
                403,
                ErrorCodes.Forbidden
            );
        }

        // Fetch the linked interval
        var linkedInterval = await unitOfWork.HabitIntervals.GetByIdAsync(premadeHabit.IntervalId);

        if (linkedInterval == null)
        {
            throw new DomainException(
                "Linked interval not found",
                404,
                ErrorCodes.IntervalNotFound
            );
        }

        // Validate stat points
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

        // Update the premade habit
        premadeHabit.Name = request.HabitName;
        premadeHabit.Description = request.Description;
        premadeHabit.IsBadHabit = request.IsBadHabit;
        premadeHabit.IconCode = request.IconCode;
        premadeHabit.CategoryType = request.CategoryType;
        premadeHabit.StatStrength = request.StatStrength;
        premadeHabit.StatIntelligence = request.StatIntelligence;
        premadeHabit.StatSocial = request.StatSocial;
        premadeHabit.StatVitality = request.StatVitality;
        premadeHabit.StatClarity = request.StatClarity;
        premadeHabit.StatCharisma = request.StatCharisma;
        premadeHabit.StatWillpower = request.StatWillpower;
        premadeHabit.UpdatedAt = DateTime.UtcNow;

        await unitOfWork.PremadeHabits.UpdateRangeAsync(new[] { premadeHabit });

        // Update the linked interval directly (no new interval creation)
        linkedInterval.GoalIntervalType = request.HabitInterval.GoalIntervalType;
        linkedInterval.ShowHabitIntervalType = request.HabitInterval.ShowHabitIntervalType;
        linkedInterval.ShowHabitOnDays = request.HabitInterval.ShowHabitOnDays;
        linkedInterval.CompletionGoal = request.HabitInterval.CompletionGoal;
        linkedInterval.UpdatedAt = DateTime.UtcNow;

        await unitOfWork.HabitIntervals.UpdateRangeAsync(new[] { linkedInterval });

        await unitOfWork.CompleteAsync();

        logger.LogInformation(
            "Updated premade habit {PremadeHabitId} by user {UserId}",
            request.PremadeHabitId,
            request.UserId
        );

        return new UpdatePublishedHabitResult();
    }
}
