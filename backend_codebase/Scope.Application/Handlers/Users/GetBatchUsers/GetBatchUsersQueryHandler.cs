using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;

namespace Scope.Application.Handlers.Users.GetBatchUsers;

public class GetBatchUsersQueryHandler(
    IUnitOfWork unitOfWork,
    ILogger<GetBatchUsersQueryHandler> logger
) : IRequestHandler<GetBatchUsersQuery, GetBatchUsersResult>
{
    public async Task<GetBatchUsersResult> Handle(
        GetBatchUsersQuery request,
        CancellationToken cancellationToken
    )
    {
        var users = await unitOfWork.Users.GetByIdsAsync(request.UserIds);

        var items = users
            .Select(u => new BatchUserItem
            {
                Id = u.Id,
                UserName = u.UserName,
                ExpAmount = u.ExpAmount,
                AvatarClass = u.AvatarClass,
                ProfilePictureFilename = u.ProfilePictureFilename,
            })
            .ToList();

        logger.LogInformation(
            "Retrieved {Count} users in batch request for {Requested} IDs",
            items.Count,
            request.UserIds.Count
        );

        return new GetBatchUsersResult { Users = items };
    }
}
