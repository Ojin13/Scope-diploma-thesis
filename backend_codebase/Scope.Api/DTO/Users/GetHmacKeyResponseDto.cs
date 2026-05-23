namespace Scope.Api.DTO.Users;

public record GetHmacKeyResponseDto
{
    public required string HmacKey { get; init; }
}
