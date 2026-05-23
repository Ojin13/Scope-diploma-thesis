using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.KeyTransfer;
using Scope.Domain.Entities.KeyTransfer;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.KeyTransfer;

namespace Scope.Infrastructure.Repositories.KeyTransfer;

public class KeyTransferSessionRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<KeyTransferSession, KeyTransferSessionEntity>(context, mapper),
        IKeyTransferSessionRepository
{
    public async Task<KeyTransferSession?> GetByTokenAsync(string token)
    {
        var entity = await Context
            .KeyTransferSessions.AsNoTracking()
            .FirstOrDefaultAsync(s => s.Token == token);

        return entity != null ? Mapper.Map<KeyTransferSession>(entity) : null;
    }

    public async Task InvalidatePendingSessionsForUserAsync(string userId)
    {
        var pendingSessions = await Context
            .KeyTransferSessions.Where(s =>
                s.UserId == userId && s.Status == KeyTransferStatus.Pending
            )
            .ToListAsync();

        foreach (var session in pendingSessions)
        {
            session.Status = KeyTransferStatus.Used;
            session.UpdatedAt = DateTime.UtcNow;
        }
    }
}
