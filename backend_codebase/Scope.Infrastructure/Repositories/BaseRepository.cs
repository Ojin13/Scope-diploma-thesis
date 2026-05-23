using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories;
using Scope.Domain.Entities;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities;

namespace Scope.Infrastructure.Repositories;

public abstract class BaseRepository<TDomain, TEntity> : IBaseRepository<TDomain>
    where TDomain : BaseModel
    where TEntity : BaseEntity
{
    protected readonly DatabaseContext Context;
    protected readonly IMapper Mapper;

    protected BaseRepository(DatabaseContext context, IMapper mapper)
    {
        Context = context;
        Mapper = mapper;
    }

    public async Task<TDomain?> GetByIdAsync(String id)
    {
        var entity = await Context
            .Set<TEntity>()
            .AsNoTracking()
            .FirstOrDefaultAsync(e => e.Id == id);
        return entity != null ? Mapper.Map<TDomain>(entity) : null;
    }

    public async Task<IEnumerable<TDomain>> GetAllAsync()
    {
        var entities = await Context.Set<TEntity>().AsNoTracking().ToListAsync();
        return entities.Select(e => Mapper.Map<TDomain>(e));
    }

    // Returns the subset of the given ids that already exist in the table.
    public async Task<HashSet<string>> GetExistingIdsAsync(IEnumerable<string> ids)
    {
        var idList = ids.ToList();
        if (!idList.Any())
            return new HashSet<string>();

        var existing = await Context
            .Set<TEntity>()
            .AsNoTracking()
            .Where(e => idList.Contains(e.Id))
            .Select(e => e.Id)
            .ToListAsync();
        return existing.ToHashSet();
    }

    public async Task AddAsync(TDomain model)
    {
        var entity = Mapper.Map<TEntity>(model);
        await Context.Set<TEntity>().AddAsync(entity);
    }

    public async Task AddRangeAsync(IEnumerable<TDomain> models)
    {
        var entities = models.Select(m => Mapper.Map<TEntity>(m));
        await Context.Set<TEntity>().AddRangeAsync(entities);
    }

    public Task UpdateAsync(TDomain entity)
    {
        return UpdateRangeAsync([entity]);
    }

    public Task UpdateRangeAsync(IEnumerable<TDomain> entities)
    {
        var entitiesToUpdate = entities.Select(e => Mapper.Map<TEntity>(e)).ToList();

        foreach (var entity in entitiesToUpdate)
        {
            var trackedEntity = Context.Set<TEntity>().Local.FirstOrDefault(e => e.Id == entity.Id);
            if (trackedEntity != null)
            {
                // Already tracked, copy values onto the tracked instance.
                Context.Entry(trackedEntity).CurrentValues.SetValues(entity);
            }
            else
            {
                // Not tracked yet, Update attaches and marks the row modified.
                Context.Set<TEntity>().Update(entity);
            }
        }

        return Task.CompletedTask;
    }

    public async Task SoftDeleteRangeAsync(IEnumerable<TDomain> models)
    {
        var ids = models.Select(m => m.Id).ToList();
        var entitiesToDelete = await Context
            .Set<TEntity>()
            .Where(e => ids.Contains(e.Id))
            .ToListAsync();

        foreach (var entity in entitiesToDelete)
        {
            entity.IsDeleted = true;
            entity.UpdatedAt = DateTime.UtcNow;
        }
    }
}
