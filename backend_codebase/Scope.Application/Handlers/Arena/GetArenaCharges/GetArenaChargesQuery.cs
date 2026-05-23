using MediatR;

namespace Scope.Application.Handlers.Arena.GetArenaCharges;

public record GetArenaChargesQuery : IRequest<GetArenaChargesResult>;
