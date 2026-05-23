using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Entities.KeyTransfer;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.KeyTransfer.ValidateKeyTransfer;

public class ValidateKeyTransferCommandHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    ILogger<ValidateKeyTransferCommandHandler> logger
) : IRequestHandler<ValidateKeyTransferCommand, ValidateKeyTransferResult>
{
    public async Task<ValidateKeyTransferResult> Handle(
        ValidateKeyTransferCommand request,
        CancellationToken cancellationToken
    )
    {
        if (currentUserService.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot validate key transfer for another user",
                403,
                ErrorCodes.Forbidden
            );
        }

        var session = await unitOfWork.KeyTransferSessions.GetByTokenAsync(request.Token);

        if (session == null)
        {
            return new ValidateKeyTransferResult
            {
                Valid = false,
                Reason = KeyTransferReason.NotFound,
                ExpiresAt = null,
            };
        }

        // Both devices must belong to the same user. We deliberately
        // return NotFound to avoid revealing that the token exists.
        if (session.UserId != request.UserId)
        {
            return new ValidateKeyTransferResult
            {
                Valid = false,
                Reason = KeyTransferReason.NotFound,
                ExpiresAt = null,
            };
        }

        if (session.Status == KeyTransferStatus.Used)
        {
            return new ValidateKeyTransferResult
            {
                Valid = false,
                Reason = KeyTransferReason.Used,
                ExpiresAt = null,
            };
        }

        if (session.ExpiresAt <= DateTime.UtcNow)
        {
            return new ValidateKeyTransferResult
            {
                Valid = false,
                Reason = KeyTransferReason.Expired,
                ExpiresAt = null,
            };
        }

        logger.LogInformation(
            "Key transfer token validated successfully for user {UserId}",
            request.UserId
        );

        return new ValidateKeyTransferResult
        {
            Valid = true,
            Reason = null,
            ExpiresAt = session.ExpiresAt,
        };
    }
}
