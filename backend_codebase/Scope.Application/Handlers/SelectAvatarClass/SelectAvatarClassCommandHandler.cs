using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.SelectAvatarClass;

public class SelectAvatarClassCommandHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    ILogger<SelectAvatarClassCommandHandler> logger
) : IRequestHandler<SelectAvatarClassCommand>
{
    public async Task Handle(SelectAvatarClassCommand request, CancellationToken cancellationToken)
    {
        if (currentUserService.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot set avatar class for another user",
                403,
                ErrorCodes.Forbidden
            );
        }

        var user = await unitOfWork.Users.GetByIdAsync(request.UserId);

        if (user == null)
        {
            throw new DomainException(
                $"User with ID {request.UserId} not found",
                404,
                ErrorCodes.UserNotFound
            );
        }

        var isFirstSelection = user.AvatarClass == null;
        user.AvatarClass = request.AvatarClass;

        if (isFirstSelection)
        {
            user.Armor = request.Armor;
            user.Strength = request.Strength;
            user.Intelligence = request.Intelligence;
            user.Speed = request.Speed;
            user.Luck = request.Luck;
            user.Vitality = request.Vitality;
        }

        user.UpdatedAt = DateTime.UtcNow;

        await unitOfWork.Users.UpdateRangeAsync([user]);
        await unitOfWork.CompleteAsync();

        logger.LogInformation(
            "User {UserId} selected avatar class {AvatarClass}",
            user.Id,
            request.AvatarClass
        );
    }
}
