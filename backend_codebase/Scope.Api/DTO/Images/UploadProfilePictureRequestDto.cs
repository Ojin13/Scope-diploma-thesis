using System.ComponentModel.DataAnnotations;

namespace Scope.Api.DTO.Images;

public record UploadProfilePictureRequestDto
{
    [Required]
    public required string ContentType { get; init; }
}
