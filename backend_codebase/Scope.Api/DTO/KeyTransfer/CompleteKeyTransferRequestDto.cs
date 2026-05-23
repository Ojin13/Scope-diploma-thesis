namespace Scope.Api.DTO.KeyTransfer;

public record CompleteKeyTransferRequestDto
{
    public required string Token { get; init; }
}
