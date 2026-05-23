using AutoMapper;
using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities;

namespace Scope.Application.Handlers.SyncChanges.Descriptors;

// Sync unit for a single entity type. Fetches existing IDs and server
// rows updated since LastSyncTime, runs the conflict resolver, and stashes
// the result in the container. Writes go through AddRange/UpdateRange;
// no SaveChanges here, so FK violations surface at the orchestrator's
// CompleteAsync.
public sealed class SyncEntityDescriptor<TDomainModel, TData> : ISyncEntityDescriptor
    where TDomainModel : BaseModel
    where TData : class, IBaseSyncData
{
    public required string Name { get; init; }

    // Pulls the request side list out of the command.
    public required Func<SyncChangesCommand, List<TData>> FromRequest { get; init; }

    // Per-user fetch of rows updated since LastSyncTime. Global/receive-only
    // types ignore the user id.
    public required Func<
        string,
        DateTime,
        CancellationToken,
        Task<List<TDomainModel>>
    > FetchUpdatedSince { get; init; }

    // IDs already in the DB. Lets the resolver split inserts from updates
    // and detect born-deleted rows. Bidirectional descriptors only.
    public Func<IEnumerable<string>, Task<HashSet<string>>>? FetchExistingIds { get; init; }

    // Resolver stages new rows here. Staging only, no commit.
    public Func<List<TDomainModel>, Task>? AddRange { get; init; }

    // Resolver stages updates here. Staging only, no commit.
    public Func<List<TDomainModel>, Task>? UpdateRange { get; init; }

    // True for entities the client can't upload (premade content). Skips
    // existing-id fetch and conflict resolution; server rows map straight
    // into the result container.
    public bool ReceiveOnly { get; init; }

    // Raw server rows from the most recent ExecuteAsync. Exposed because
    // TimePeriodSyncStep needs the pre-conflict state, not just the
    // resolved TData in the container. Scoped per request.
    public IReadOnlyList<TDomainModel> LastUpdatedFromServer { get; private set; } =
        Array.Empty<TDomainModel>();

    public async Task ExecuteAsync(
        string userId,
        SyncChangesCommand request,
        SyncResultContainer container,
        IMapper mapper,
        CancellationToken cancellationToken
    )
    {
        var updatedFromServer = await FetchUpdatedSince(
            userId,
            request.LastSyncTime,
            cancellationToken
        );
        LastUpdatedFromServer = updatedFromServer;

        if (ReceiveOnly)
        {
            var echoed = updatedFromServer.Select(e => mapper.Map<TData>(e)).ToList();
            container.Set(echoed);
            return;
        }

        // Bidirectional descriptors need all three of these.
        if (FetchExistingIds is null || AddRange is null || UpdateRange is null)
        {
            throw new InvalidOperationException(
                $"Bidirectional descriptor {Name} must define FetchExistingIds, AddRange, and UpdateRange."
            );
        }

        var itemsFromRequest = FromRequest(request);
        var existingIds = await FetchExistingIds(itemsFromRequest.Select(x => x.Id));

        var synced = await SyncConflictResolver.ResolveEntityUpdates(
            mapper,
            itemsFromRequest,
            updatedFromServer,
            existingIds,
            AddRange,
            UpdateRange
        );

        container.Set(synced);
    }
}
