using MediatR;
using Scope.Domain.Entities;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.ProcessGrantReward;

public record ProcessGrantRewardCommand : IRequest<ProcessGrantRewardResult>
{
    public required string UserId { get; init; }
    public required List<GrantRewardEvent> Events { get; init; }
    public required User User { get; init; }
}

public record GrantRewardEvent
{
    public required string EventId { get; init; }
    public required int GoldAmount { get; init; }
    public required int ExpAmount { get; init; }
    public required int SilverAmount { get; init; }
    public required RewardReason Reason { get; init; }
    public required DateTime OccurredAt { get; init; }
    public string? IdempotencyKey { get; init; }
}

public record ProcessGrantRewardResult
{
    public required List<string> SuccessfulIds { get; init; }
}
