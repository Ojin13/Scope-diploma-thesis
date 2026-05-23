using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Projects;
using Scope.Domain.Entities.Projects;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Projects;

namespace Scope.Infrastructure.Repositories.Projects;

public class ProjectRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<Project, ProjectEntity>(context, mapper),
        IProjectRepository
{
    public async Task<List<Project>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .Projects.AsNoTracking()
            .Where(p => p.UserId == userId && p.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<Project>(e)).ToList();
    }
}
