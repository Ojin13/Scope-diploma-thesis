namespace Scope.Api.DTO.Users;

public record CreateUserResponseDto
{
    public required string UserId { get; init; }
}
