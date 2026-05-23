using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;

namespace Scope.Application.Handlers.GetUserById;

// Returns a public user summary for the requested id. When the id does
// not resolve, usually a stale PremadeHabit.AuthorId pointing at a user
// who deleted their account, we return a tombstone with IsDeleted=true
// instead of 404. This lets the client clear the stale ref and stop
// hitting this endpoint every time the author's habit is opened.
public class GetUserByIdQueryHandler(
    IUnitOfWork unitOfWork,
    ILogger<GetUserByIdQueryHandler> logger
) : IRequestHandler<GetUserByIdQuery, GetUserByIdResult>
{
    private const string TombstoneUserName = "Deleted user";

    public async Task<GetUserByIdResult> Handle(
        GetUserByIdQuery request,
        CancellationToken cancellationToken
    )
    {
        var user = await unitOfWork.Users.GetByIdAsync(request.UserId);

        if (user == null)
        {
            logger.LogInformation("Returning tombstone for unknown user {UserId}", request.UserId);

            var now = DateTime.UtcNow;
            return new GetUserByIdResult
            {
                Id = request.UserId,
                UserName = TombstoneUserName,
                Email = string.Empty,
                IsAnonymous = false,
                ProfilePictureFilename = null,
                CreatedAt = now,
                UpdatedAt = now,
                IsDeleted = true,
                AvatarClass = null,
                ExpAmount = 0,
            };
        }

        logger.LogInformation("Retrieved user {UserId}", request.UserId);

        return new GetUserByIdResult
        {
            Id = user.Id,
            UserName = user.UserName,
            Email = user.Email,
            IsAnonymous = user.IsAnonymous,
            ProfilePictureFilename = user.ProfilePictureFilename,
            CreatedAt = user.CreatedAt,
            UpdatedAt = user.UpdatedAt,
            IsDeleted = user.IsDeleted,
            AvatarClass = user.AvatarClass,
            ExpAmount = user.ExpAmount,
        };
    }
}
