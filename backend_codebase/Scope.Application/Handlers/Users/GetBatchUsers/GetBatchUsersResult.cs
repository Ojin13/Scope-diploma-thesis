using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.Users.GetBatchUsers;

public record GetBatchUsersResult
{
    public required List<BatchUserItem> Users { get; init; }
}

public record BatchUserItem
{
    public required string Id { get; init; }
    public required string UserName { get; init; }
    public required int ExpAmount { get; init; }
    public AvatarClass? AvatarClass { get; init; }
    public string? ProfilePictureFilename { get; init; }
}
