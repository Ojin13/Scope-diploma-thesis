using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.GetUserById;

// Public user summary for GET /users/{id}. Any authenticated user can
// call this for any user id (to hydrate premade habit authors, other
// avatars), so only fields safe to expose publicly live here. The shape
// mirrors BatchUserDto and LeaderboardEntryDto.
//
// For the caller's own full record (gold, combat stats, real-life stats,
// gender, birth year) use GET /users/current.
public record GetUserByIdResult
{
    public required string Id { get; init; }
    public required string UserName { get; init; }
    public required string Email { get; init; }
    public required bool IsAnonymous { get; init; }
    public string? ProfilePictureFilename { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
    public AvatarClass? AvatarClass { get; init; }
    public int ExpAmount { get; init; }
}
