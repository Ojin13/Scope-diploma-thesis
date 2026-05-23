using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.WhatsNew;

namespace Scope.Infrastructure.Entities.WhatsNew;

public class WhatsNewItemEntity : BaseEntity
{
    [MaxLength(256)]
    public required string Title { get; set; }

    public required string Body { get; set; }

    public required DateTime PublishedAt { get; set; }

    public required WhatsNewType Type { get; set; }
}
