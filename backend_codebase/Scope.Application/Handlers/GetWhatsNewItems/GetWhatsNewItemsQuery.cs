using MediatR;
using Scope.Application.DataContracts;

namespace Scope.Application.Handlers.GetWhatsNewItems;

public record GetWhatsNewItemsQuery : IRequest<GetWhatsNewItemsResult>;

public record GetWhatsNewItemsResult
{
    public required List<WhatsNewItemData> Items { get; init; }
}
