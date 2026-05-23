using AutoMapper;

namespace Scope.Application.Handlers.SyncChanges.Descriptors;

// Non-generic handle so descriptors can live in one ordered list. Name is
// the canonical wire-level entity name, keep it stable.
public interface ISyncEntityDescriptor
{
    string Name { get; }

    Task ExecuteAsync(
        string userId,
        SyncChangesCommand request,
        SyncResultContainer container,
        IMapper mapper,
        CancellationToken cancellationToken
    );
}
