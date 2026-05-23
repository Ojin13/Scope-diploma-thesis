namespace Scope.Application.DataContracts.Interfaces;

// Shared base for all synced entity data contracts. SyncConflictResolver
// uses this for generic conflict resolution. UserId on the owning
// contracts is nullable because controllers fill it from the auth
// context, it's never trusted from the client.
public interface IBaseSyncData
{
    string Id { get; }
    DateTime CreatedAt { get; }
    DateTime UpdatedAt { get; }
    bool IsDeleted { get; }
}
