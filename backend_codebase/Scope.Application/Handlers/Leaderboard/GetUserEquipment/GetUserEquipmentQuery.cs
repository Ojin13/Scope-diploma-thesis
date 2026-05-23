using MediatR;

namespace Scope.Application.Handlers.Leaderboard.GetUserEquipment;

public record GetUserEquipmentQuery : IRequest<GetUserEquipmentResult>
{
    public required string UserId { get; init; }
}
