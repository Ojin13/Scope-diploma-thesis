using AutoMapper;
using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities;

namespace Scope.Application.Handlers.SyncChanges;

// Conflict resolution for sync. Last write wins, delete always wins.
public static class SyncConflictResolver
{
    // Resolves entity updates between client sync data and server state.
    // Inserts new rows, echoes born-deleted rows without inserting, and for
    // existing rows the request wins when newer and the server row isn't
    // deleted; otherwise the DB wins. Server updates not touched by conflict
    // resolution are appended at the end.
    public static async Task<List<TSyncData>> ResolveEntityUpdates<TDomainModel, TSyncData>(
        IMapper mapper,
        List<TSyncData> syncDataFromRequest,
        List<TDomainModel> updatedEntitiesFromServer,
        HashSet<string> existingIds,
        Func<List<TDomainModel>, Task> addRangeAsync,
        Func<List<TDomainModel>, Task> updateRangeAsync
    )
        where TDomainModel : BaseModel
        where TSyncData : IBaseSyncData
    {
        List<TSyncData> updatedSyncDataResult = new List<TSyncData>();
        List<TDomainModel> entitiesToUpdate = new List<TDomainModel>();

        // Insert new entities that do not exist in the DB.
        var newEntitiesToInsert = syncDataFromRequest
            .Where(entity => !existingIds.Contains(entity.Id) && !entity.IsDeleted)
            .Select(entity => mapper.Map<TDomainModel>(entity))
            .ToList();

        if (newEntitiesToInsert.Any())
        {
            await addRangeAsync(newEntitiesToInsert);
            updatedSyncDataResult.AddRange(
                newEntitiesToInsert.Select(e => mapper.Map<TSyncData>(e))
            );
        }

        var bornDeletedToAcknowledge = syncDataFromRequest
            .Where(entity => !existingIds.Contains(entity.Id) && entity.IsDeleted)
            .ToList();
        updatedSyncDataResult.AddRange(bornDeletedToAcknowledge);

        // Resolve updates for existing entities.
        var updatedEntitiesFromRequest = syncDataFromRequest
            .Where(entity => existingIds.Contains(entity.Id))
            .ToList();

        // Build lookup for faster conflict detection
        var serverEntitiesById = updatedEntitiesFromServer.ToDictionary(e => e.Id);

        // First sync request data
        foreach (var entityFromRequest in updatedEntitiesFromRequest)
        {
            // Find corresponding entity from server updates (this updates updateDbModel if found)
            serverEntitiesById.TryGetValue(entityFromRequest.Id, out var updatedDbModel);

            // No conflict, just update.
            if (updatedDbModel == null)
            {
                updatedSyncDataResult.Add(mapper.Map<TSyncData>(entityFromRequest));
                entitiesToUpdate.Add(mapper.Map<TDomainModel>(entityFromRequest));
                continue;
            }

            // If there is conflict, meaning both db entity and offline entity were independently updated, resolve by last-write-wins (delete always wins)
            if (updatedDbModel.UpdatedAt < entityFromRequest.UpdatedAt)
            {
                if (updatedDbModel.IsDeleted)
                {
                    // DB wins - delete always wins
                    updatedSyncDataResult.Add(mapper.Map<TSyncData>(updatedDbModel));
                }
                else
                {
                    // Request wins
                    entitiesToUpdate.Add(mapper.Map<TDomainModel>(entityFromRequest));
                    updatedSyncDataResult.Add(mapper.Map<TSyncData>(entityFromRequest));
                }
            }
            else
            {
                // DB has newer update - DB wins
                updatedSyncDataResult.Add(mapper.Map<TSyncData>(updatedDbModel));
            }
        }

        if (entitiesToUpdate.Any())
        {
            await updateRangeAsync(entitiesToUpdate);
        }

        // Append server side updates that were not touched by conflict resolution.
        var handledIds = updatedSyncDataResult.Select(e => e.Id).ToHashSet();
        foreach (var entityFromServer in updatedEntitiesFromServer)
        {
            // Skip entities that were already handled in conflict resolution
            if (!handledIds.Contains(entityFromServer.Id))
            {
                updatedSyncDataResult.Add(mapper.Map<TSyncData>(entityFromServer));
            }
        }

        return updatedSyncDataResult;
    }
}
