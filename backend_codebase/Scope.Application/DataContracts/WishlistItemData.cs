using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Inventory;

namespace Scope.Application.DataContracts;

public record WishlistItemData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string Name { get; init; }
    public string? Description { get; init; }
    public string? ImageFilename { get; init; }
    public required int SilverPrice { get; init; }
    public WishlistItemStatus Status { get; init; }
    public DateTime? PurchasedAt { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
