namespace Scope.Application.Handlers.Admin.GrantItem;

public record AdminGrantItemCommandResult
{
    public required string ItemInstanceId { get; init; }
    public required string InventoryEntryId { get; init; }
}
