using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.ArchivePublishedHabit;

public class ArchivePublishedHabitCommandHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    ILogger<ArchivePublishedHabitCommandHandler> logger
) : IRequestHandler<ArchivePublishedHabitCommand, ArchivePublishedHabitResult>
{
    public async Task<ArchivePublishedHabitResult> Handle(
        ArchivePublishedHabitCommand request,
        CancellationToken cancellationToken
    )
    {
        // Verify authenticated user matches request
        if (currentUserService.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot archive published habit for another user",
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
                "Only the author can archive this habit",
                403,
                ErrorCodes.Forbidden
            );
        }

        // Already archived - nothing to do
        if (premadeHabit.IsArchived)
        {
            return new ArchivePublishedHabitResult();
        }

        // Archive the premade habit
        premadeHabit.IsArchived = true;
        premadeHabit.UpdatedAt = DateTime.UtcNow;
        await unitOfWork.PremadeHabits.UpdateRangeAsync(new[] { premadeHabit });

        await unitOfWork.CompleteAsync();

        logger.LogInformation(
            "Archived premade habit {PremadeHabitId} by user {UserId}",
            request.PremadeHabitId,
            request.UserId
        );

        return new ArchivePublishedHabitResult();
    }
}
