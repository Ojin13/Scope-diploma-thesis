using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Users.GetHmacKey;

public class GetHmacKeyQueryHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    ILogger<GetHmacKeyQueryHandler> logger
) : IRequestHandler<GetHmacKeyQuery, GetHmacKeyResult>
{
    public async Task<GetHmacKeyResult> Handle(
        GetHmacKeyQuery request,
        CancellationToken cancellationToken
    )
    {
        if (currentUserService.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot access another user's HMAC key",
                403,
                ErrorCodes.Forbidden
            );
        }

        var user = await unitOfWork.Users.GetByIdAsync(request.UserId);

        if (user == null)
        {
            throw new DomainException("User not found", 404, ErrorCodes.UserNotFound);
        }

        if (string.IsNullOrEmpty(user.HmacKey))
        {
            throw new DomainException(
                "No HMAC key found for user",
                404,
                ErrorCodes.HmacKeyNotFound
            );
        }

        logger.LogInformation("Retrieved HMAC key for user {UserId}", request.UserId);

        return new GetHmacKeyResult { HmacKey = user.HmacKey };
    }
}
