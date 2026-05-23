using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain.Entities;
using Scope.Domain.Entities.ExpLedger;
using Scope.Domain.Entities.GoldLedger;
using Scope.Domain.Entities.SilverLedger;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.ProcessGrantReward;

public class ProcessGrantRewardCommandHandler(
    IUnitOfWork unitOfWork,
    ILogger<ProcessGrantRewardCommandHandler> logger,
    ICurrentUserService currentUserService
) : IRequestHandler<ProcessGrantRewardCommand, ProcessGrantRewardResult>
{
    public async Task<ProcessGrantRewardResult> Handle(
        ProcessGrantRewardCommand request,
        CancellationToken cancellationToken
    )
    {
        var successfulIds = new List<string>();

        if (!request.Events.Any())
        {
            return new ProcessGrantRewardResult { SuccessfulIds = successfulIds };
        }

        var currentUserId = currentUserService.UserId;
        if (string.IsNullOrEmpty(currentUserId) || currentUserId != request.UserId)
        {
            return new ProcessGrantRewardResult { SuccessfulIds = successfulIds };
        }

        var user = request.User;

        var ledgerGoldSum = await unitOfWork.GoldLedgerEntries.SumForUserAsync(
            currentUserId,
            cancellationToken
        );
        var ledgerExpSum = await unitOfWork.ExpLedgerEntries.SumForUserAsync(
            currentUserId,
            cancellationToken
        );
        var ledgerSilverSum = await unitOfWork.SilverLedgerEntries.SumForUserAsync(
            currentUserId,
            cancellationToken
        );

        if (user.GoldAmount != ledgerGoldSum)
        {
            logger.LogWarning(
                "Snapping drifted gold balance to ledger sum. UserId: {UserId} User.GoldAmount: {UserAmount} LedgerSum: {LedgerSum}",
                currentUserId,
                user.GoldAmount,
                ledgerGoldSum
            );
            user.GoldAmount = ledgerGoldSum;
        }
        if (user.ExpAmount != ledgerExpSum)
        {
            logger.LogWarning(
                "Snapping drifted exp balance to ledger sum. UserId: {UserId} User.ExpAmount: {UserAmount} LedgerSum: {LedgerSum}",
                currentUserId,
                user.ExpAmount,
                ledgerExpSum
            );
            user.ExpAmount = ledgerExpSum;
        }
        if (user.SilverAmount != ledgerSilverSum)
        {
            logger.LogWarning(
                "Snapping drifted silver balance to ledger sum. UserId: {UserId} User.SilverAmount: {UserAmount} LedgerSum: {LedgerSum}",
                currentUserId,
                user.SilverAmount,
                ledgerSilverSum
            );
            user.SilverAmount = ledgerSilverSum;
        }

        // Dedup: batch query existing idempotency keys per currency so we
        // skip events that already landed (device retries, cross-device
        // duplicates). Events with no IdempotencyKey bypass dedup (malformed
        // payloads or pre-rollout clients).
        var batchKeys = request
            .Events.Where(e => !string.IsNullOrEmpty(e.IdempotencyKey))
            .Select(e => e.IdempotencyKey!)
            .Distinct()
            .ToList();

        var existingGoldKeys = new HashSet<string>();
        var existingSilverKeys = new HashSet<string>();
        var existingExpKeys = new HashSet<string>();
        if (batchKeys.Count > 0)
        {
            existingGoldKeys = await unitOfWork.GoldLedgerEntries.FindExistingIdempotencyKeysAsync(
                currentUserId,
                batchKeys,
                cancellationToken
            );
            existingSilverKeys =
                await unitOfWork.SilverLedgerEntries.FindExistingIdempotencyKeysAsync(
                    currentUserId,
                    batchKeys,
                    cancellationToken
                );
            existingExpKeys = await unitOfWork.ExpLedgerEntries.FindExistingIdempotencyKeysAsync(
                currentUserId,
                batchKeys,
                cancellationToken
            );
        }

        var userGoldChanged = false;
        var userExpChanged = false;
        var userSilverChanged = false;

        foreach (var rewardEvent in request.Events)
        {
            try
            {
                // Guardrail, reject events that happened before the user existed.
                if (rewardEvent.OccurredAt < user.CreatedAt)
                {
                    logger.LogWarning(
                        "Rejecting reward event that occurred before user registration. EventId: {EventId}, OccurredAt: {OccurredAt}, UserCreatedAt: {UserCreatedAt}",
                        rewardEvent.EventId,
                        rewardEvent.OccurredAt,
                        user.CreatedAt
                    );
                    successfulIds.Add(rewardEvent.EventId);
                    continue;
                }

                var idempotencyKey = rewardEvent.IdempotencyKey;
                var hasKey = !string.IsNullOrEmpty(idempotencyKey);

                if (rewardEvent.GoldAmount != 0)
                {
                    if (hasKey && existingGoldKeys.Contains(idempotencyKey!))
                    {
                        logger.LogInformation(
                            "Skipping duplicate gold ledger entry. EventId: {EventId} IdempotencyKey: {IdempotencyKey}",
                            rewardEvent.EventId,
                            idempotencyKey
                        );
                    }
                    else
                    {
                        var goldEntry = new GoldLedgerEntry
                        {
                            Id = Guid.NewGuid().ToString(),
                            UserId = currentUserId,
                            Amount = rewardEvent.GoldAmount,
                            Reason = rewardEvent.Reason,
                            OccurredAt = rewardEvent.OccurredAt,
                            IdempotencyKey = idempotencyKey,
                            CreatedAt = DateTime.UtcNow,
                            UpdatedAt = DateTime.UtcNow,
                            IsDeleted = false,
                        };
                        await unitOfWork.GoldLedgerEntries.AddRangeAsync([goldEntry]);
                        user.GoldAmount += rewardEvent.GoldAmount;
                        userGoldChanged = true;
                        if (hasKey)
                        {
                            existingGoldKeys.Add(idempotencyKey!);
                        }
                    }
                }

                if (rewardEvent.ExpAmount != 0)
                {
                    if (hasKey && existingExpKeys.Contains(idempotencyKey!))
                    {
                        logger.LogInformation(
                            "Skipping duplicate exp ledger entry. EventId: {EventId} IdempotencyKey: {IdempotencyKey}",
                            rewardEvent.EventId,
                            idempotencyKey
                        );
                    }
                    else
                    {
                        var expEntry = new ExpLedgerEntry
                        {
                            Id = Guid.NewGuid().ToString(),
                            UserId = currentUserId,
                            Amount = rewardEvent.ExpAmount,
                            Reason = rewardEvent.Reason,
                            OccurredAt = rewardEvent.OccurredAt,
                            IdempotencyKey = idempotencyKey,
                            CreatedAt = DateTime.UtcNow,
                            UpdatedAt = DateTime.UtcNow,
                            IsDeleted = false,
                        };
                        await unitOfWork.ExpLedgerEntries.AddRangeAsync([expEntry]);
                        user.ExpAmount += rewardEvent.ExpAmount;
                        userExpChanged = true;
                        if (hasKey)
                        {
                            existingExpKeys.Add(idempotencyKey!);
                        }
                    }
                }

                if (rewardEvent.SilverAmount != 0)
                {
                    if (hasKey && existingSilverKeys.Contains(idempotencyKey!))
                    {
                        logger.LogInformation(
                            "Skipping duplicate silver ledger entry. EventId: {EventId} IdempotencyKey: {IdempotencyKey}",
                            rewardEvent.EventId,
                            idempotencyKey
                        );
                    }
                    else
                    {
                        var silverEntry = new SilverLedgerEntry
                        {
                            Id = Guid.NewGuid().ToString(),
                            UserId = currentUserId,
                            Amount = rewardEvent.SilverAmount,
                            Reason = rewardEvent.Reason,
                            OccurredAt = rewardEvent.OccurredAt,
                            IdempotencyKey = idempotencyKey,
                            CreatedAt = DateTime.UtcNow,
                            UpdatedAt = DateTime.UtcNow,
                            IsDeleted = false,
                        };
                        await unitOfWork.SilverLedgerEntries.AddRangeAsync([silverEntry]);
                        user.SilverAmount += rewardEvent.SilverAmount;
                        userSilverChanged = true;
                        if (hasKey)
                        {
                            existingSilverKeys.Add(idempotencyKey!);
                        }
                    }
                }

                successfulIds.Add(rewardEvent.EventId);
            }
            catch (Exception ex)
            {
                logger.LogError(
                    ex,
                    "Failed to process grant reward event. EventId: {EventId}, GoldAmount: {GoldAmount}, ExpAmount: {ExpAmount}, SilverAmount: {SilverAmount}, Reason: {Reason}",
                    rewardEvent.EventId,
                    rewardEvent.GoldAmount,
                    rewardEvent.ExpAmount,
                    rewardEvent.SilverAmount,
                    rewardEvent.Reason
                );
            }
        }

        if (userGoldChanged || userExpChanged || userSilverChanged)
        {
            var reconciliationTime = DateTime.UtcNow;

            if (userGoldChanged)
            {
                await ReconcileGoldAsync(user, reconciliationTime);
            }
            if (userExpChanged)
            {
                await ReconcileExpAsync(user, reconciliationTime);
            }
            if (userSilverChanged)
            {
                await ReconcileSilverAsync(user, reconciliationTime);
            }

            user.UpdatedAt = DateTime.UtcNow;
        }

        return new ProcessGrantRewardResult { SuccessfulIds = successfulIds };
    }

    private async Task ReconcileGoldAsync(User user, DateTime reconciliationTime)
    {
        if (user.GoldAmount >= 0)
        {
            return;
        }

        var shortfall = -user.GoldAmount;
        await unitOfWork.GoldLedgerEntries.AddRangeAsync([
            new GoldLedgerEntry
            {
                Id = Guid.NewGuid().ToString(),
                UserId = user.Id,
                Amount = shortfall,
                Reason = RewardReason.OverdrawReconciliation,
                OccurredAt = reconciliationTime,
                CreatedAt = DateTime.UtcNow,
                UpdatedAt = DateTime.UtcNow,
                IsDeleted = false,
            },
        ]);
        user.GoldAmount = 0;
        logger.LogWarning(
            "Overdraw reconciliation. UserId: {UserId} Currency: Gold Shortfall: {Shortfall}",
            user.Id,
            shortfall
        );
    }

    private async Task ReconcileExpAsync(User user, DateTime reconciliationTime)
    {
        if (user.ExpAmount >= 0)
        {
            return;
        }

        var shortfall = -user.ExpAmount;
        await unitOfWork.ExpLedgerEntries.AddRangeAsync([
            new ExpLedgerEntry
            {
                Id = Guid.NewGuid().ToString(),
                UserId = user.Id,
                Amount = shortfall,
                Reason = RewardReason.OverdrawReconciliation,
                OccurredAt = reconciliationTime,
                CreatedAt = DateTime.UtcNow,
                UpdatedAt = DateTime.UtcNow,
                IsDeleted = false,
            },
        ]);
        user.ExpAmount = 0;
        logger.LogWarning(
            "Overdraw reconciliation. UserId: {UserId} Currency: Exp Shortfall: {Shortfall}",
            user.Id,
            shortfall
        );
    }

    private async Task ReconcileSilverAsync(User user, DateTime reconciliationTime)
    {
        if (user.SilverAmount >= 0)
        {
            return;
        }

        var shortfall = -user.SilverAmount;
        await unitOfWork.SilverLedgerEntries.AddRangeAsync([
            new SilverLedgerEntry
            {
                Id = Guid.NewGuid().ToString(),
                UserId = user.Id,
                Amount = shortfall,
                Reason = RewardReason.OverdrawReconciliation,
                OccurredAt = reconciliationTime,
                CreatedAt = DateTime.UtcNow,
                UpdatedAt = DateTime.UtcNow,
                IsDeleted = false,
            },
        ]);
        user.SilverAmount = 0;
        logger.LogWarning(
            "Overdraw reconciliation. UserId: {UserId} Currency: Silver Shortfall: {Shortfall}",
            user.Id,
            shortfall
        );
    }
}
