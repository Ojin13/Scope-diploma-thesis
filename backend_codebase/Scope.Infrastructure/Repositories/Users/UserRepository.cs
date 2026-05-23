using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Users;
using Scope.Domain.Entities.Users;
using Scope.Domain.Services;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Repositories.Users;

public class UserRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<User, UserEntity>(context, mapper),
        IUserRepository
{
    public async Task<User?> GetByEmailAsync(string email)
    {
        UserEntity? userEntity = await Context
            .Users.AsNoTracking()
            .FirstOrDefaultAsync(u => u.Email == email);
        return userEntity != null ? Mapper.Map<User>(userEntity) : null;
    }

    public async Task<bool> ExistsByEmailAsync(string email)
    {
        return await Context.Users.AsNoTracking().AnyAsync(u => u.Email == email);
    }

    public async Task<bool> DeleteAsync(string userId)
    {
        var user = await Context.Users.FirstOrDefaultAsync(u => u.Id == userId);
        if (user == null)
        {
            return false;
        }

        Context.Users.Remove(user);
        return true;
    }

    public async Task<DateTime?> ResetAsync(string userId)
    {
        var user = await Context.Users.FirstOrDefaultAsync(u => u.Id == userId);
        if (user == null)
        {
            return null;
        }

        await using var transaction = await Context.Database.BeginTransactionAsync();

        try
        {
            var premadeArchivedAt = DateTime.UtcNow;
            await Context
                .PremadeHabits.Where(p => p.AuthorId == userId)
                .ExecuteUpdateAsync(s =>
                    s.SetProperty(p => p.AuthorId, (string?)null)
                        .SetProperty(p => p.IsArchived, true)
                        .SetProperty(p => p.UpdatedAt, premadeArchivedAt)
                );

            await Context.EquippedItems.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.InventoryEntries.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.DailyShopItems.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.ItemInstances.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.WishlistItems.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.ArenaFights.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.DungeonFights.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context
                .AdventureQuestMonsters.Where(e => e.UserId == userId)
                .ExecuteDeleteAsync();
            await Context.AdventureQuests.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.ChecklistItems.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.ExpLedgerEntries.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.GoldLedgerEntries.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.SilverLedgerEntries.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.UserAchievements.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.KeyTransferSessions.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.Projects.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.GoalHabitConnectors.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.TaskGoalConnectors.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.Infocards.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.Goals.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.JournalEntries.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.Soldiers.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.HabitCompletionLogs.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.HabitIntervals.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.Habits.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.HabitUnits.Where(e => e.UserId == userId).ExecuteDeleteAsync();
            await Context.Tasks.Where(e => e.UserId == userId).ExecuteDeleteAsync();

            var resetAtUtc = DateTime.UtcNow;
            user.ResetAt = resetAtUtc;

            // Wipe progression, keep identity fields.
            user.GoldAmount = 0;
            user.SilverAmount = 0;
            user.ExpAmount = 0;
            user.Armor = 0;
            user.Strength = 0;
            user.Intelligence = 0;
            user.Speed = 0;
            user.Luck = 0;
            user.Vitality = 0;
            user.RealLifeStrength = 50;
            user.RealLifeIntelligence = 50;
            user.RealLifeSocial = 50;
            user.RealLifeVitality = 50;
            user.RealLifeClarity = 50;
            user.RealLifeCharisma = 50;
            user.RealLifeWillpower = 50;
            user.AvatarClass = null;
            user.HasCompletedChecklist = false;
            user.ProfilePictureFilename = null;

            // Flush tracked user field updates inside the transaction so
            // they commit together with the ExecuteDeleteAsync statements.
            await Context.SaveChangesAsync();
            await transaction.CommitAsync();
            return resetAtUtc;
        }
        catch
        {
            await transaction.RollbackAsync();
            throw;
        }
    }

    public async Task<List<User>> GetByIdsAsync(List<string> userIds)
    {
        var entities = await Context
            .Users.AsNoTracking()
            .Where(u => userIds.Contains(u.Id))
            .ToListAsync();
        return entities.Select(e => Mapper.Map<User>(e)).ToList();
    }

    public async Task<List<User>> GetLeaderboardPageAsync(int offset, int limit)
    {
        var entities = await Context
            .Users.AsNoTracking()
            .Where(u => !u.IsDeleted && !u.IsAnonymous)
            .OrderByDescending(u => u.ExpAmount)
            .ThenBy(u => u.CreatedAt)
            .Skip(offset)
            .Take(limit)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<User>(e)).ToList();
    }

    public async Task<int> GetNonAnonymousUserCountAsync()
    {
        return await Context.Users.AsNoTracking().CountAsync(u => !u.IsDeleted && !u.IsAnonymous);
    }

    public async Task<int> GetUserRankAsync(string userId)
    {
        var user = await Context
            .Users.AsNoTracking()
            .FirstOrDefaultAsync(u => u.Id == userId && !u.IsDeleted);

        if (user == null)
        {
            return 0;
        }

        var rank =
            await Context
                .Users.AsNoTracking()
                .CountAsync(u =>
                    !u.IsDeleted
                    && !u.IsAnonymous
                    && (
                        u.ExpAmount > user.ExpAmount
                        || (u.ExpAmount == user.ExpAmount && u.CreatedAt < user.CreatedAt)
                    )
                ) + 1;

        return rank;
    }

    public async Task<User?> GetRandomMatchmakeOpponentAsync(
        string excludeUserId,
        int expAmount,
        IReadOnlyCollection<string>? excludeOpponentIds = null
    )
    {
        var level = ExperienceService.CalculateLevelFromExperience(expAmount);
        var (narrowMargin, wideMargin) = GetMatchmakingMargins(level, expAmount);

        var minExpNarrow = Math.Max(0, expAmount - narrowMargin);
        var maxExpNarrow = expAmount + narrowMargin;

        var excludedIds = excludeOpponentIds is { Count: > 0 }
            ? excludeOpponentIds.ToHashSet()
            : null;

        var baseQuery = Context
            .Users.AsNoTracking()
            .Where(u =>
                !u.IsDeleted && !u.IsAnonymous && u.Id != excludeUserId && u.AvatarClass != null
            );

        if (excludedIds != null)
        {
            baseQuery = baseQuery.Where(u => !excludedIds.Contains(u.Id));
        }

        // Narrow band first.
        var entity = await baseQuery
            .Where(u => u.ExpAmount >= minExpNarrow && u.ExpAmount <= maxExpNarrow)
            .OrderBy(_ => Guid.NewGuid())
            .FirstOrDefaultAsync();

        if (entity != null)
        {
            return Mapper.Map<User>(entity);
        }

        // Fall back to the wide band.
        var minExpWide = Math.Max(0, expAmount - wideMargin);
        var maxExpWide = expAmount + wideMargin;

        entity = await baseQuery
            .Where(u => u.ExpAmount >= minExpWide && u.ExpAmount <= maxExpWide)
            .OrderBy(_ => Guid.NewGuid())
            .FirstOrDefaultAsync();

        if (entity != null)
        {
            return Mapper.Map<User>(entity);
        }

        // Last resort, any eligible user.
        entity = await baseQuery.OrderBy(_ => Guid.NewGuid()).FirstOrDefaultAsync();

        return entity != null ? Mapper.Map<User>(entity) : null;
    }

    // Returns the narrow and wide exp offsets for the given level tier.
    // Low levels get tighter bands to avoid lopsided matchups.
    private static (int Narrow, int Wide) GetMatchmakingMargins(int level, int expAmount) =>
        level switch
        {
            <= 5 => (150, 300),
            <= 10 => (250, 500),
            _ => (Math.Max((int)(expAmount * 0.3), 500), Math.Max((int)(expAmount * 0.6), 1000)),
        };

    public async Task<User?> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entity = await Context
            .Users.AsNoTracking()
            .FirstOrDefaultAsync(u => u.Id == userId && u.UpdatedAt > since);
        return entity != null ? Mapper.Map<User>(entity) : null;
    }
}
