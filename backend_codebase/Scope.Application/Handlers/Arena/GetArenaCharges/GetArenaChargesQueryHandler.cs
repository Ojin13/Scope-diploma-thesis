using MediatR;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Entities;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Arena.GetArenaCharges;

// Computes the authoritative arena charge count for today. Charges are
// derived, never stored: free from journal eligibility, purchased from
// the gold ledger, used from arena fights.
//
// "Today" is the UTC calendar day, so the free-ticket grant and the
// fight-consumption counter both roll over at UTC midnight.
public class GetArenaChargesQueryHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService
) : IRequestHandler<GetArenaChargesQuery, GetArenaChargesResult>
{
    // Free charges granted when the user has journaled today.
    public const int MaxDailyFreeCharges = 4;

    public async Task<GetArenaChargesResult> Handle(
        GetArenaChargesQuery request,
        CancellationToken cancellationToken
    )
    {
        var userId =
            currentUserService.UserId
            ?? throw new DomainException("User is not authenticated", 401, ErrorCodes.Unauthorized);

        var todayStart = DateTime.UtcNow.Date;

        return await ComputeChargesAsync(unitOfWork, userId, todayStart, cancellationToken);
    }

    // Shared with PurchaseArenaEntryCommandHandler so the purchase response
    // and the standalone GET stay consistent.
    internal static async Task<GetArenaChargesResult> ComputeChargesAsync(
        IUnitOfWork unitOfWork,
        string userId,
        DateTime todayStart,
        CancellationToken cancellationToken
    )
    {
        var hasJournalEntryToday = await unitOfWork.JournalEntries.HasEntryCreatedSinceAsync(
            userId,
            todayStart,
            cancellationToken
        );
        var purchased = await unitOfWork.GoldLedgerEntries.CountByReasonSinceAsync(
            userId,
            RewardReason.ArenaEntryPurchase,
            todayStart,
            cancellationToken
        );
        var used = await unitOfWork.ArenaFights.CountCreatedSinceAsync(
            userId,
            todayStart,
            cancellationToken
        );

        var free = hasJournalEntryToday ? MaxDailyFreeCharges : 0;
        var total = free + purchased;
        var available = Math.Max(0, total - used);

        return new GetArenaChargesResult
        {
            Free = free,
            Purchased = purchased,
            Used = used,
            Available = available,
            HasJournalEntryToday = hasJournalEntryToday,
        };
    }
}
