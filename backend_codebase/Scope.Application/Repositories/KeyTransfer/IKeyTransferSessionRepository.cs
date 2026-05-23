using Scope.Domain.Entities.KeyTransfer;

namespace Scope.Application.Repositories.KeyTransfer;

public interface IKeyTransferSessionRepository : IBaseRepository<KeyTransferSession>
{
    Task<KeyTransferSession?> GetByTokenAsync(string token);
    Task InvalidatePendingSessionsForUserAsync(string userId);
}
