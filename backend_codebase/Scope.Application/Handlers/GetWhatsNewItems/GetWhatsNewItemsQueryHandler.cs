using AutoMapper;
using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.DataContracts;
using Scope.Application.Repositories;

namespace Scope.Application.Handlers.GetWhatsNewItems;

public class GetWhatsNewItemsQueryHandler(
    IUnitOfWork unitOfWork,
    IMapper mapper,
    ILogger<GetWhatsNewItemsQueryHandler> logger
) : IRequestHandler<GetWhatsNewItemsQuery, GetWhatsNewItemsResult>
{
    public async Task<GetWhatsNewItemsResult> Handle(
        GetWhatsNewItemsQuery request,
        CancellationToken cancellationToken
    )
    {
        var items = await unitOfWork.WhatsNewItems.GetAllActiveOrderedByPublishedAtDescAsync();
        var data = items.Select(mapper.Map<WhatsNewItemData>).ToList();

        logger.LogInformation("Retrieved {Count} what's new items", data.Count);

        return new GetWhatsNewItemsResult { Items = data };
    }
}
