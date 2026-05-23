using Scope.Domain.Entities.Inventory;

namespace Scope.Api.DTO.Leaderboard;

public record UserEquippedItemResponseDto
{
    public required string Id { get; init; }
    public required EquipmentSlot Slot { get; init; }
    public required string ItemInstanceId { get; init; }
    public required string ItemName { get; init; }
    public required string ItemDescription { get; init; }
    public required string ImagePath { get; init; }
    public string? ImageUrl { get; init; }
    public required ItemType ItemType { get; init; }
    public required ItemRarity Rarity { get; init; }
    public required int ItemLevel { get; init; }
    public required int BuyPrice { get; init; }
    public required string BaseStats { get; init; }
    public required string BonusStats { get; init; }
}
