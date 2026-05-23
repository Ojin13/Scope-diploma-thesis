using MediatR;

namespace Scope.Application.Handlers.GetUserById;

public record GetUserByIdQuery : IRequest<GetUserByIdResult>
{
    public required string UserId { get; init; }
}
