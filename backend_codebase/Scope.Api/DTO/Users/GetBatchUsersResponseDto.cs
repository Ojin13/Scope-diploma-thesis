using Scope.Domain.Entities.Users;

namespace Scope.Api.DTO.Users;

public record BatchUserDto
{
    public required string Id { get; init; }
    public required string UserName { get; init; }
    public required int ExpAmount { get; init; }
    public AvatarClass? AvatarClass { get; init; }
    public string? ProfilePictureFilename { get; init; }
}

public record GetBatchUsersResponseDto
{
    public required List<BatchUserDto> Users { get; init; }
}
