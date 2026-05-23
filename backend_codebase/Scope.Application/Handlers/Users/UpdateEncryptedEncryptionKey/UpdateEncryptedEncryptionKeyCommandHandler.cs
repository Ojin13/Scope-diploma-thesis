using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Users.UpdateEncryptedEncryptionKey;

public class UpdateEncryptedEncryptionKeyCommandHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    ILogger<UpdateEncryptedEncryptionKeyCommandHandler> logger
) : IRequestHandler<UpdateEncryptedEncryptionKeyCommand, UpdateEncryptedEncryptionKeyResult>
{
    public async Task<UpdateEncryptedEncryptionKeyResult> Handle(
        UpdateEncryptedEncryptionKeyCommand request,
        CancellationToken cancellationToken
    )
    {
        if (currentUserService.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot update another user's encryption key",
                403,
                ErrorCodes.Forbidden
            );
        }

        var user = await unitOfWork.Users.GetByIdAsync(request.UserId);

        if (user == null)
        {
            throw new DomainException("User not found", 404, ErrorCodes.UserNotFound);
        }

        user.EncryptedEncryptionKey = request.EncryptedEncryptionKey;
        user.UpdatedAt = DateTime.UtcNow;

        await unitOfWork.Users.UpdateRangeAsync([user]);
        await unitOfWork.CompleteAsync();

        logger.LogInformation("Updated encrypted encryption key for user {UserId}", request.UserId);

        return new UpdateEncryptedEncryptionKeyResult { Success = true };
    }
}
