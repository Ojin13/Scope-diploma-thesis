using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Tasks;
using Scope.Domain.Entities.Tasks;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Tasks;

namespace Scope.Infrastructure.Repositories.Tasks;

public class TaskRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<TaskModel, TaskEntity>(context, mapper),
        ITaskRepository
{
    public async Task<List<TaskModel>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .Tasks.AsNoTracking()
            .Where(t => t.UserId == userId && t.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<TaskModel>(e)).ToList();
    }
}
