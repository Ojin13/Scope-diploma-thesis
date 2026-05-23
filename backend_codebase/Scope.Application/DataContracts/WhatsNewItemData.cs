using Scope.Domain.Entities.WhatsNew;

namespace Scope.Application.DataContracts;

public record WhatsNewItemData
{
    public required string Id { get; init; }
    public required string Title { get; init; }
    public required string Body { get; init; }
    public required DateTime PublishedAt { get; init; }
    public required WhatsNewType Type { get; init; }
}
