using Scope.Domain.Entities.Projects;

namespace Scope.Application.Repositories.Projects;

public interface IProjectRepository : IBaseRepository<Project>
{
    Task<List<Project>> FindUpdatedSinceAsync(string userId, DateTime since);
}
