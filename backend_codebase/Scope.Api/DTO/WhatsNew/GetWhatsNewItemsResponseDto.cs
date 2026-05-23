using Scope.Application.DataContracts;

namespace Scope.Api.DTO.WhatsNew;

public record GetWhatsNewItemsResponseDto
{
    public required List<WhatsNewItemData> Items { get; init; }
}
