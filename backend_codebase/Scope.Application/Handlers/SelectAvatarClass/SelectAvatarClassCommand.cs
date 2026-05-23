using MediatR;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.SelectAvatarClass;

public record SelectAvatarClassCommand : IRequest
{
    public required string UserId { get; init; }
    public required AvatarClass AvatarClass { get; init; }
    public required int Armor { get; init; }
    public required int Strength { get; init; }
    public required int Intelligence { get; init; }
    public required int Speed { get; init; }
    public required int Luck { get; init; }
    public required int Vitality { get; init; }
}
