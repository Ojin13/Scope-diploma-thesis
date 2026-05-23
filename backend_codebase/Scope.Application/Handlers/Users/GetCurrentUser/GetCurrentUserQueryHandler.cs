using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Users.GetCurrentUser;

// Full user row for the authenticated caller. The client hits this right
// after login so its local DB has the authoritative server-side state.
//
// Unlike GetUserById (which serves cross-user callers and scrubs private
// fields), this returns everything except the encrypted encryption key,
// so the local row is complete before sync runs.
public class GetCurrentUserQueryHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    ILogger<GetCurrentUserQueryHandler> logger
) : IRequestHandler<GetCurrentUserQuery, GetCurrentUserResult>
{
    public async Task<GetCurrentUserResult> Handle(
        GetCurrentUserQuery request,
        CancellationToken cancellationToken
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            throw new DomainException(
                "No authenticated user",
                401,
                ErrorCodes.AuthenticationRequired
            );
        }

        var user = await unitOfWork.Users.GetByIdAsync(userId);

        if (user == null)
        {
            throw new DomainException(
                $"User with ID {userId} not found",
                404,
                ErrorCodes.UserNotFound
            );
        }

        logger.LogInformation("Retrieved current user {UserId}", userId);

        return new GetCurrentUserResult
        {
            Id = user.Id,
            UserName = user.UserName,
            Email = user.Email,
            IsAnonymous = user.IsAnonymous,
            ProfilePictureFilename = user.ProfilePictureFilename,
            CreatedAt = user.CreatedAt,
            UpdatedAt = user.UpdatedAt,
            IsDeleted = user.IsDeleted,
            GoldAmount = user.GoldAmount,
            ExpAmount = user.ExpAmount,
            SilverAmount = user.SilverAmount,
            Armor = user.Armor,
            Strength = user.Strength,
            Intelligence = user.Intelligence,
            Speed = user.Speed,
            Luck = user.Luck,
            Vitality = user.Vitality,
            AvatarClass = user.AvatarClass,
            RealLifeStrength = user.RealLifeStrength,
            RealLifeIntelligence = user.RealLifeIntelligence,
            RealLifeSocial = user.RealLifeSocial,
            RealLifeVitality = user.RealLifeVitality,
            RealLifeClarity = user.RealLifeClarity,
            RealLifeCharisma = user.RealLifeCharisma,
            RealLifeWillpower = user.RealLifeWillpower,
            HasCompletedChecklist = user.HasCompletedChecklist,
            Gender = user.Gender,
            BirthYear = user.BirthYear,
        };
    }
}
