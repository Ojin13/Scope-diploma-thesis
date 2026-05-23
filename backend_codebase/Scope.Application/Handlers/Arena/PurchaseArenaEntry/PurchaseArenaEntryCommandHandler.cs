using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Handlers.Arena.GetArenaCharges;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Entities;
using Scope.Domain.Entities.GoldLedger;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Arena.PurchaseArenaEntry;

// Deducts gold and records an arena entry purchase atomically. The ledger
// write here is the single source of truth for the purchased charges
// visible via GetArenaChargesQueryHandler.
public class PurchaseArenaEntryCommandHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    ILogger<PurchaseArenaEntryCommandHandler> logger
) : IRequestHandler<PurchaseArenaEntryCommand, PurchaseArenaEntryResult>
{
    // Sanity upper bound on client declared cost. The real cost formula is
    // on the client, this cap is defense in depth.
    private const int MaxCost = 100_000;

    public async Task<PurchaseArenaEntryResult> Handle(
        PurchaseArenaEntryCommand request,
        CancellationToken cancellationToken
    )
    {
        var userId =
            currentUserService.UserId
            ?? throw new DomainException("User is not authenticated", 401, ErrorCodes.Unauthorized);

        if (request.Cost <= 0 || request.Cost > MaxCost)
        {
            throw new DomainException(
                $"Invalid arena entry cost: {request.Cost}",
                400,
                ErrorCodes.InvalidArenaEntryCost
            );
        }

        if (string.IsNullOrWhiteSpace(request.IdempotencyKey))
        {
            throw new DomainException("IdempotencyKey is required", 400, ErrorCodes.InvalidRequest);
        }

        var user =
            await unitOfWork.Users.GetByIdAsync(userId)
            ?? throw new DomainException($"User {userId} not found", 404, ErrorCodes.UserNotFound);

        var todayStart = DateTime.UtcNow.Date;

        // Self heal gold drift before the balance check, same pattern as
        // ProcessGrantRewardCommandHandler.
        var ledgerSum = await unitOfWork.GoldLedgerEntries.SumForUserAsync(
            userId,
            cancellationToken
        );
        if (user.GoldAmount != ledgerSum)
        {
            logger.LogWarning(
                "Snapping drifted gold balance to ledger sum before arena purchase. UserId: {UserId} User.GoldAmount: {UserAmount} LedgerSum: {LedgerSum}",
                userId,
                user.GoldAmount,
                ledgerSum
            );
            user.GoldAmount = ledgerSum;
        }

        // Idempotency: if this key already landed, do not double charge.
        // Returning the current state lets a retrying client converge.
        var existingKeys = await unitOfWork.GoldLedgerEntries.FindExistingIdempotencyKeysAsync(
            userId,
            [request.IdempotencyKey],
            cancellationToken
        );
        var alreadyProcessed = existingKeys.Contains(request.IdempotencyKey);

        if (!alreadyProcessed)
        {
            if (user.GoldAmount < request.Cost)
            {
                throw new DomainException(
                    "Insufficient gold for arena entry",
                    400,
                    ErrorCodes.InsufficientGold
                );
            }

            var now = DateTime.UtcNow;
            await unitOfWork.GoldLedgerEntries.AddRangeAsync([
                new GoldLedgerEntry
                {
                    Id = Guid.NewGuid().ToString(),
                    UserId = userId,
                    Amount = -request.Cost,
                    Reason = RewardReason.ArenaEntryPurchase,
                    OccurredAt = now,
                    IdempotencyKey = request.IdempotencyKey,
                    CreatedAt = now,
                    UpdatedAt = now,
                    IsDeleted = false,
                },
            ]);
            user.GoldAmount -= request.Cost;
            user.UpdatedAt = now;
            await unitOfWork.Users.UpdateRangeAsync([user]);
            await unitOfWork.CompleteAsync();

            logger.LogInformation(
                "Arena entry purchased. UserId: {UserId} Cost: {Cost} NewGold: {NewGold}",
                userId,
                request.Cost,
                user.GoldAmount
            );
        }
        else
        {
            logger.LogInformation(
                "Duplicate arena entry purchase ignored. UserId: {UserId} IdempotencyKey: {IdempotencyKey}",
                userId,
                request.IdempotencyKey
            );
        }

        var charges = await GetArenaChargesQueryHandler.ComputeChargesAsync(
            unitOfWork,
            userId,
            todayStart,
            cancellationToken
        );

        return new PurchaseArenaEntryResult
        {
            GoldAmount = user.GoldAmount,
            SilverAmount = user.SilverAmount,
            Charges = charges,
        };
    }
}
