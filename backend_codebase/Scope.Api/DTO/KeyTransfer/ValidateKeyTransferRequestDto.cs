namespace Scope.Api.DTO.KeyTransfer;

public record ValidateKeyTransferRequestDto
{
    public required string Token { get; init; }
}
