using Scope.Domain.Entities.Users;

namespace Scope.Api.DTO.Users;

public record SelectAvatarClassRequestDto
{
    public required AvatarClass AvatarClass { get; init; }
    public required int Armor { get; init; }
    public required int Strength { get; init; }
    public required int Intelligence { get; init; }
    public required int Speed { get; init; }
    public required int Luck { get; init; }
    public required int Vitality { get; init; }
}
