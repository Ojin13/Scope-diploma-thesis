using MediatR;
using Scope.Application.Handlers.Leaderboard.GetUserEquipment;

namespace Scope.Application.Handlers.Arena.GetArenaMatchmake;

public record GetArenaMatchmakeQuery : IRequest<GetUserEquipmentResult>;
