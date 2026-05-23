using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Entities.KeyTransfer;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.KeyTransfer.CompleteKeyTransfer;

public class CompleteKeyTransferCommandHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    ILogger<CompleteKeyTransferCommandHandler> logger
) : IRequestHandler<CompleteKeyTransferCommand, CompleteKeyTransferResult>
{
    public async Task<CompleteKeyTransferResult> Handle(
        CompleteKeyTransferCommand request,
        CancellationToken cancellationToken
    )
    {
        if (currentUserService.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot complete key transfer for another user",
                403,
                ErrorCodes.Forbidden
            );
        }

        var session = await unitOfWork.KeyTransferSessions.GetByTokenAsync(request.Token);

        if (session == null)
        {
            throw new DomainException(
                "Transfer session not found",
                404,
                ErrorCodes.SessionNotFound
            );
        }

        // Both devices must belong to the same user.
        if (session.UserId != request.UserId)
        {
            throw new DomainException(
                "Unauthorized access to transfer session",
                403,
                ErrorCodes.Unauthorized
            );
        }

        // Idempotent, if already done just return success.
        if (session.Status == KeyTransferStatus.Used)
        {
            return new CompleteKeyTransferResult { Success = true };
        }

        // Check expiry
        if (session.ExpiresAt <= DateTime.UtcNow)
        {
            throw new DomainException("Transfer session expired", 400, ErrorCodes.SessionExpired);
        }

        // Mark as used
        var now = DateTime.UtcNow;
        session.Status = KeyTransferStatus.Used;
        session.CompletedAt = now;
        session.UpdatedAt = now;

        await unitOfWork.KeyTransferSessions.UpdateRangeAsync(new[] { session });
        await unitOfWork.CompleteAsync();

        logger.LogInformation("Key transfer session completed for user {UserId}", request.UserId);

        return new CompleteKeyTransferResult { Success = true };
    }
}
