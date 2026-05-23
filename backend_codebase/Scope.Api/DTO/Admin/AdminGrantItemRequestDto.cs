using Scope.Domain.Entities.Inventory;

namespace Scope.Api.DTO.Admin;

public record AdminGrantItemRequestDto
{
    public required string Password { get; init; }
    public required string Name { get; init; }
    public required string Description { get; init; }
    public required string ImagePath { get; init; }
    public string? ImageUrl { get; init; }
    public required ItemType ItemType { get; init; }
    public required ItemRarity Rarity { get; init; }
    public required int ItemLevel { get; init; }
    public required int BuyPrice { get; init; }
    public required Dictionary<string, int> BaseStats { get; init; }
    public required Dictionary<string, int> BonusStats { get; init; }
}
