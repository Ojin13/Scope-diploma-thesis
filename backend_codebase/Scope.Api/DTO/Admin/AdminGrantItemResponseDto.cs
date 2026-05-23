namespace Scope.Api.DTO.Admin;

public record AdminGrantItemResponseDto
{
    public required string ItemInstanceId { get; init; }
    public required string InventoryEntryId { get; init; }
}
