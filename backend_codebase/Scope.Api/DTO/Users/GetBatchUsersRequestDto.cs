namespace Scope.Api.DTO.Users;

public record GetBatchUsersRequestDto
{
    public required List<string> UserIds { get; init; }
}
