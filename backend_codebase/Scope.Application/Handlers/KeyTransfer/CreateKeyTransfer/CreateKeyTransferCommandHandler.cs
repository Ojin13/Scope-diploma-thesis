using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Entities.KeyTransfer;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.KeyTransfer.CreateKeyTransfer;

public class CreateKeyTransferCommandHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    ILogger<CreateKeyTransferCommandHandler> logger
) : IRequestHandler<CreateKeyTransferCommand, CreateKeyTransferResult>
{
    private const int TokenExpiryMinutes = 5;

    public async Task<CreateKeyTransferResult> Handle(
        CreateKeyTransferCommand request,
        CancellationToken cancellationToken
    )
    {
        if (currentUserService.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot create key transfer for another user",
                403,
                ErrorCodes.Forbidden
            );
        }

        var user = await unitOfWork.Users.GetByIdAsync(request.UserId);
        if (user == null)
        {
            throw new DomainException("User not found", 404, ErrorCodes.UserNotFound);
        }

        // Only one pending session per user, invalidate any existing ones.
        await unitOfWork.KeyTransferSessions.InvalidatePendingSessionsForUserAsync(request.UserId);

        var now = DateTime.UtcNow;
        var token = Guid.NewGuid().ToString();
        var expiresAt = now.AddMinutes(TokenExpiryMinutes);

        var session = new KeyTransferSession
        {
            Id = Guid.NewGuid().ToString(),
            Token = token,
            UserId = request.UserId,
            Status = KeyTransferStatus.Pending,
            ExpiresAt = expiresAt,
            CreatedAt = now,
            UpdatedAt = now,
            IsDeleted = false,
            CompletedAt = null,
        };

        await unitOfWork.KeyTransferSessions.AddAsync(session);
        await unitOfWork.CompleteAsync();

        logger.LogInformation(
            "Created key transfer session for user {UserId}, expires at {ExpiresAt}",
            request.UserId,
            expiresAt
        );

        return new CreateKeyTransferResult { Token = token, ExpiresAt = expiresAt };
    }
}
