using AutoMapper;
using MediatR;
using Scope.Application.DataContracts;
using Scope.Application.Handlers.SyncChanges.Descriptors;
using Scope.Application.Handlers.SyncChanges.Services;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.SyncChanges;

// Thin orchestrator. CompleteAsync is the commit boundary; anything after
// it is post-commit.
public class SyncChangesCommandHandler(
    IUnitOfWork unitOfWork,
    IMapper mapper,
    ICurrentUserService currentUserService,
    SyncPreconditionGate gate,
    SyncEntityDescriptorRegistry descriptorRegistry,
    TimePeriodSyncStep timePeriodStep,
    ChecklistSelfHealer selfHealer,
    DailyEntityCleanupService cleanupService,
    WishlistBlobPurger wishlistBlobPurger,
    PremadeHabitDependencyAugmenter dependencyAugmenter
) : IRequestHandler<SyncChangesCommand, SyncChangesCommandResult>
{
    // Subtracted from handler start before returning as the client cursor.
    // Covers the gap between UpdatedAt being set and the transaction committing
    // on a concurrent request, plus client wall-clock drift.
    private static readonly TimeSpan SyncCursorSafetyMargin = TimeSpan.FromMinutes(10);

    public async Task<SyncChangesCommandResult> Handle(
        SyncChangesCommand request,
        CancellationToken cancellationToken
    )
    {
        var handlerStartUtc = DateTime.UtcNow;
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            throw new AuthenticationException("User ID not found");
        }

        var gateResult = await gate.EnforceAsync(userId, request, cancellationToken);
        if (gateResult.ResetRequired is not null)
        {
            return gateResult.ResetRequired;
        }

        var container = new SyncResultContainer();
        foreach (var descriptor in descriptorRegistry.Descriptors)
        {
            await descriptor.ExecuteAsync(userId, request, container, mapper, cancellationToken);
        }
        await timePeriodStep.ExecuteAsync(request, container, cancellationToken);

        var selfHealResult = await selfHealer.MaybeHealAsync(userId, cancellationToken);
        var syncedUsers = await BuildSyncedUsersAsync(userId, request, selfHealResult);

        // Pre-commit so stale deletes land atomically with the sync.
        await cleanupService.PurgeStaleDailyRowsAsync(userId, cancellationToken);

        await unitOfWork.CompleteAsync();

        // Post-commit: blob purge must not run inside the transaction (see
        // WishlistBlobPurger).
        await wishlistBlobPurger.PurgeAsync(userId, cancellationToken);

        // Mutates the container lists in place. Runs post-commit since it
        // only reads DB state.
        await dependencyAugmenter.AugmentAsync(
            container.Get<HabitData>(),
            container.Get<PremadeHabitData>(),
            container.Get<HabitUnitData>(),
            container.Get<HabitIntervalData>(),
            cancellationToken
        );

        return container.ToSucceededResult(
            syncPerformedAt: handlerStartUtc - SyncCursorSafetyMargin,
            serverResetAt: gateResult.User.ResetAt,
            syncedUsers: syncedUsers
        );
    }

    // User is read-only during sync. Returned only when it changed since
    // last sync, or self-heal just flipped the checklist flag, so the
    // client picks up the new value without another round trip.
    private async Task<List<UserData>> BuildSyncedUsersAsync(
        string userId,
        SyncChangesCommand request,
        SelfHealResult selfHealResult
    )
    {
        var updatedUser = selfHealResult.SelfHealed
            ? selfHealResult.User
            : await unitOfWork.Users.FindUpdatedSinceAsync(userId, request.LastSyncTime);
        return updatedUser != null
            ? new List<UserData> { mapper.Map<UserData>(updatedUser) }
            : new List<UserData>();
    }
}
