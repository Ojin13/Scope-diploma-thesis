using Scope.Domain.Entities.WhatsNew;

namespace Scope.Application.Repositories.WhatsNew;

public interface IWhatsNewRepository : IBaseRepository<WhatsNewItem>
{
    Task<IEnumerable<WhatsNewItem>> GetAllActiveOrderedByPublishedAtDescAsync();
}
