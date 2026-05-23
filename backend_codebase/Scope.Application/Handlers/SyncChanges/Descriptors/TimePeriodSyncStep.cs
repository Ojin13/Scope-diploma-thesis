using AutoMapper;
using Scope.Application.DataContracts;
using Scope.Application.Repositories;
using Scope.Domain.Entities.Goals;
using Scope.Domain.Entities.Journal;
using Scope.Domain.Entities.Tasks;

namespace Scope.Application.Handlers.SyncChanges.Descriptors;

// Doesn't fit the descriptor shape. Its fetch set is the union of IDs
// referenced by Task, JournalEntry, Goal and Infocard, so it has to run
// after those steps populate their LastUpdatedFromServer.
//
// Reads the pre-conflict server lists rather than the post-conflict
// container entries: a server-only delete with a newer timestamp still
// needs its TimePeriod pulled down so the client can reconcile.
public sealed class TimePeriodSyncStep(
    IUnitOfWork unitOfWork,
    IMapper mapper,
    SyncEntityDescriptorRegistry registry
)
{
    public async Task ExecuteAsync(
        SyncChangesCommand request,
        SyncResultContainer container,
        CancellationToken cancellationToken
    )
    {
        var referencedIds = new HashSet<string>();

        referencedIds.UnionWith(request.TasksForSync.Select(t => t.TimePeriodId));
        referencedIds.UnionWith(
            registry.Get<TaskModel, TaskData>().LastUpdatedFromServer.Select(t => t.TimePeriodId)
        );

        referencedIds.UnionWith(request.JournalEntriesForSync.Select(j => j.TimePeriodId));
        referencedIds.UnionWith(
            registry
                .Get<JournalEntry, JournalEntryData>()
                .LastUpdatedFromServer.Select(j => j.TimePeriodId)
        );

        referencedIds.UnionWith(request.GoalsForSync.Select(g => g.TimePeriodId));
        referencedIds.UnionWith(
            registry.Get<Goal, GoalData>().LastUpdatedFromServer.Select(g => g.TimePeriodId)
        );

        referencedIds.UnionWith(request.InfocardsForSync.Select(i => i.TimePeriodId));
        referencedIds.UnionWith(
            registry.Get<Infocard, InfocardData>().LastUpdatedFromServer.Select(i => i.TimePeriodId)
        );

        referencedIds.UnionWith(request.TimePeriodsForSync.Select(t => t.Id));

        var existingIds = await unitOfWork.TimePeriods.GetExistingIdsAsync(
            request.TimePeriodsForSync.Select(t => t.Id)
        );
        var updatedFromServer = await unitOfWork.TimePeriods.FindByIdsUpdatedSinceAsync(
            referencedIds.ToList(),
            request.LastSyncTime
        );

        var synced = await SyncConflictResolver.ResolveEntityUpdates(
            mapper,
            request.TimePeriodsForSync,
            updatedFromServer,
            existingIds,
            unitOfWork.TimePeriods.AddRangeAsync,
            unitOfWork.TimePeriods.UpdateRangeAsync
        );

        container.Set(synced);
    }
}
