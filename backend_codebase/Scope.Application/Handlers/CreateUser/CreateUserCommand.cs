using MediatR;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.CreateUser;

public record CreateUserCommand : IRequest<CreateUserCommandResult>
{
    public required string Id { get; init; }
    public required string UserName { get; init; }
    public required string Email { get; init; }
    public required bool IsAnonymous { get; init; }
    public string? ProfilePictureFilename { get; init; }
    public required string EncryptedEncryptionKey { get; init; }
    public required string HmacKey { get; init; }
    public OnboardingGender? Gender { get; init; }
    public int? BirthYear { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
