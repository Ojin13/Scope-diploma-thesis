using Scope.Application.Repositories;
using Scope.Domain;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.SyncChanges.Services;

// Pre-sync checks: user exists, no pending reset. Returns the User so
// callers don't refetch. Throws on terminal failures (missing user) to
// keep the orchestrator linear.
//
// Reset isn't a failure, it comes back via SyncGateResult.ResetRequired
// and the controller maps it to 409 RESET_REQUIRED. UserId always comes
// from auth, never from the incoming command.
public sealed class SyncPreconditionGate(IUnitOfWork unitOfWork)
{
    public async Task<SyncGateResult> EnforceAsync(
        string userId,
        SyncChangesCommand request,
        CancellationToken cancellationToken
    )
    {
        var user = await unitOfWork.Users.GetByIdAsync(userId);
        if (user == null)
        {
            throw new DomainException("Account has been deleted", 409, ErrorCodes.AccountDeleted);
        }

        if (
            user.ResetAt != null
            && (request.ClientResetAtUtc == null || request.ClientResetAtUtc < user.ResetAt)
        )
        {
            return new SyncGateResult(user, new SyncChangesResetRequiredResult(user.ResetAt.Value));
        }

        return new SyncGateResult(user, null);
    }
}

public sealed record SyncGateResult(User User, SyncChangesResetRequiredResult? ResetRequired);
