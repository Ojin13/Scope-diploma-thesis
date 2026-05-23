using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Habits;
using Scope.Domain.Entities.Habits;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Habits;

namespace Scope.Infrastructure.Repositories.Habits;

public class PremadeHabitRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<PremadeHabit, PremadeHabitEntity>(context, mapper),
        IPremadeHabitRepository
{
    public async Task<List<PremadeHabit>> FindUpdatedSinceAsync(DateTime since)
    {
        // Default premade habits only (no author, not archived). `!IsArchived`
        // is load-bearing: when a user deletes their account the FK nulls
        // AuthorId on their published habits, making them look like system
        // defaults. DeleteUserCommandHandler archives those first, otherwise
        // they'd flow through the sync cursor to fresh clients and cause FK
        // violations against template units/intervals the clients haven't seeded.
        var entities = await Context
            .PremadeHabits.AsNoTracking()
            .Where(p => p.UpdatedAt > since && p.AuthorId == null && !p.IsArchived)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<PremadeHabit>(e)).ToList();
    }

    public async Task ArchiveByAuthorIdAsync(string authorId)
    {
        var habits = await Context
            .PremadeHabits.Where(p => p.AuthorId == authorId && !p.IsArchived)
            .ToListAsync();
        foreach (var habit in habits)
        {
            habit.IsArchived = true;
            habit.UpdatedAt = DateTime.UtcNow;
        }
    }

    public async Task<List<PremadeHabit>> GetAllCustomAsync()
    {
        // Get all custom published premade habits (those with AuthorId != null)
        // Exclude archived habits so they don't appear in the public list
        // Use Include to eager load Unit and Interval to avoid N+1 queries
        var entities = await Context
            .PremadeHabits.AsNoTracking()
            .Include(p => p.Unit)
            .Include(p => p.Interval)
            .Where(p => p.AuthorId != null && !p.IsDeleted && !p.IsArchived)
            .OrderByDescending(p => p.NumberOfUsers)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<PremadeHabit>(e)).ToList();
    }

    public async Task<List<PremadeHabit>> GetByIdsAsync(IEnumerable<string> ids)
    {
        var idList = ids.ToList();
        if (!idList.Any())
        {
            return new List<PremadeHabit>();
        }

        var entities = await Context
            .PremadeHabits.AsNoTracking()
            .Where(p => idList.Contains(p.Id))
            .ToListAsync();
        return entities.Select(e => Mapper.Map<PremadeHabit>(e)).ToList();
    }

    public async Task UpdateNumberOfUsersAsync(Dictionary<string, int> habitIdToChange)
    {
        if (!habitIdToChange.Any())
        {
            return;
        }

        var habitIds = habitIdToChange.Keys.ToList();

        var habitsToUpdate = await Context
            .PremadeHabits.Where(p => habitIds.Contains(p.Id))
            .ToListAsync();

        foreach (var habit in habitsToUpdate)
        {
            if (habitIdToChange.TryGetValue(habit.Id, out var change))
            {
                // Ensure NumberOfUsers doesn't go negative
                habit.NumberOfUsers = Math.Max(0, habit.NumberOfUsers + change);
                habit.UpdatedAt = DateTime.UtcNow;
            }
        }
    }
}
