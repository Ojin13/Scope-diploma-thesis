using Scope.Domain.Entities.Inventory;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.Leaderboard.GetUserEquipment;

public record EquippedItemDetail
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

public record GetUserEquipmentResult
{
    public required string Id { get; init; }
    public required string UserName { get; init; }
    public required int ExpAmount { get; init; }
    public AvatarClass? AvatarClass { get; init; }
    public string? ProfilePictureFilename { get; init; }
    public int Armor { get; init; }
    public int Strength { get; init; }
    public int Intelligence { get; init; }
    public int Speed { get; init; }
    public int Luck { get; init; }
    public int Vitality { get; init; }
    public int RealLifeStrength { get; init; }
    public int RealLifeIntelligence { get; init; }
    public int RealLifeSocial { get; init; }
    public int RealLifeVitality { get; init; }
    public int RealLifeClarity { get; init; }
    public int RealLifeCharisma { get; init; }
    public int RealLifeWillpower { get; init; }
    public required List<EquippedItemDetail> EquippedItems { get; init; }
}
