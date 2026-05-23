using MediatR;

namespace Scope.Application.Handlers.Users.GetBatchUsers;

public record GetBatchUsersQuery : IRequest<GetBatchUsersResult>
{
    public required List<string> UserIds { get; init; }
}
