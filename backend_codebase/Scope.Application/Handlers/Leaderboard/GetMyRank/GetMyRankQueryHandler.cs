using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Leaderboard.GetMyRank;

public class GetMyRankQueryHandler(IUnitOfWork unitOfWork, ILogger<GetMyRankQueryHandler> logger)
    : IRequestHandler<GetMyRankQuery, GetMyRankResult>
{
    public async Task<GetMyRankResult> Handle(
        GetMyRankQuery request,
        CancellationToken cancellationToken
    )
    {
        var user = await unitOfWork.Users.GetByIdAsync(request.UserId);

        if (user == null)
        {
            throw new DomainException(
                $"User with ID {request.UserId} not found",
                404,
                ErrorCodes.UserNotFound
            );
        }

        var rank = await unitOfWork.Users.GetUserRankAsync(request.UserId);
        var totalPlayers = await unitOfWork.Users.GetNonAnonymousUserCountAsync();

        logger.LogInformation(
            "User {UserId} has rank {Rank} out of {TotalPlayers}",
            request.UserId,
            rank,
            totalPlayers
        );

        return new GetMyRankResult { Rank = rank, TotalPlayers = totalPlayers };
    }
}
