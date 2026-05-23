using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Achievements;
using Scope.Domain.Entities.Achievements;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Achievements;

namespace Scope.Infrastructure.Repositories.Achievements;

public class UserAchievementRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<UserAchievement, UserAchievementEntity>(context, mapper),
        IUserAchievementRepository
{
    public async Task<List<UserAchievement>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .UserAchievements.AsNoTracking()
            .Where(ua => ua.UserId == userId && ua.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<UserAchievement>(e)).ToList();
    }

    public async Task<Dictionary<string, int>> GetUnlockCountsAsync()
    {
        return await Context
            .UserAchievements.AsNoTracking()
            .Where(ua => !ua.IsDeleted)
            .GroupBy(ua => ua.AchievementDefinitionId)
            .ToDictionaryAsync(g => g.Key, g => g.Select(ua => ua.UserId).Distinct().Count());
    }
}
