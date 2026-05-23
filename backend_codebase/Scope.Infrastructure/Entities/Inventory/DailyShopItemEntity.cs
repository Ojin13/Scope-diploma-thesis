using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Inventory;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Inventory;

public class DailyShopItemEntity : BaseEntity
{
    public required string UserId { get; set; }

    [MaxLength(512)]
    public required string Name { get; set; }

    [MaxLength(2048)]
    public required string Description { get; set; }

    [MaxLength(1024)]
    public required string ImagePath { get; set; }

    public ItemType ItemType { get; set; }

    [MaxLength(4096)]
    public required string BaseStats { get; set; }

    [MaxLength(4096)]
    public required string BonusStats { get; set; }

    public required int BuyPrice { get; set; }
    public required int ItemLevel { get; set; }
    public ItemRarity Rarity { get; set; }

    [MaxLength(256)]
    public required string TemplateId { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
}
