using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Inventory;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Inventory;

public class WishlistItemEntity : BaseEntity
{
    public required string UserId { get; set; }

    [MaxLength(512)]
    public required string Name { get; set; }

    [MaxLength(2048)]
    public string? Description { get; set; }

    [MaxLength(512)]
    public string? ImageFilename { get; set; }

    public required int SilverPrice { get; set; }
    public WishlistItemStatus Status { get; set; }
    public DateTime? PurchasedAt { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
}
