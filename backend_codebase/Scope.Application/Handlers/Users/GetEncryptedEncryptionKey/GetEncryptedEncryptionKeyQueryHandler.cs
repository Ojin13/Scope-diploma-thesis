using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Users.GetEncryptedEncryptionKey;

public class GetEncryptedEncryptionKeyQueryHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    ILogger<GetEncryptedEncryptionKeyQueryHandler> logger
) : IRequestHandler<GetEncryptedEncryptionKeyQuery, GetEncryptedEncryptionKeyResult>
{
    public async Task<GetEncryptedEncryptionKeyResult> Handle(
        GetEncryptedEncryptionKeyQuery request,
        CancellationToken cancellationToken
    )
    {
        if (currentUserService.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot access another user's encryption key",
                403,
                ErrorCodes.Forbidden
            );
        }

        var user = await unitOfWork.Users.GetByIdAsync(request.UserId);

        if (user == null)
        {
            throw new DomainException("User not found", 404, ErrorCodes.UserNotFound);
        }

        if (string.IsNullOrEmpty(user.EncryptedEncryptionKey))
        {
            throw new DomainException(
                "No encrypted encryption key found for user",
                404,
                ErrorCodes.EncryptionKeyNotFound
            );
        }

        logger.LogInformation(
            "Retrieved encrypted encryption key for user {UserId}",
            request.UserId
        );

        return new GetEncryptedEncryptionKeyResult
        {
            EncryptedEncryptionKey = user.EncryptedEncryptionKey,
        };
    }
}
