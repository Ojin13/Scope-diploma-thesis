using Scope.Domain.Entities.Checklist;

namespace Scope.Application.Repositories.Checklist;

public interface IChecklistItemRepository : IBaseRepository<ChecklistItem>
{
    Task<List<ChecklistItem>> FindUpdatedSinceAsync(string userId, DateTime since);

    // Number of distinct ChecklistItemType values the user has at least
    // one completed non deleted row for. Used by ChecklistSelfHealer to
    // recover User.HasCompletedChecklist.
    Task<int> CountDistinctCompletedTypesAsync(
        string userId,
        CancellationToken cancellationToken = default
    );
}
