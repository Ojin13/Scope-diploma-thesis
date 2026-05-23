using System.Text.Json;
using System.Text.Json.Serialization;
using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Domain;
using Scope.Domain.Entities.Events;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.UploadUserEvents;

// Routes uploaded events to specialised processors. The User entity is
// loaded once and shared across every user mutating processor so their
// field changes compose into a single persisted row. Without the shared
// load each processor would reload via AsNoTracking, get a stale snapshot
// and clobber earlier processor mutations at CompleteAsync.
public partial class UploadUserEventsCommandHandler(
    IUnitOfWork unitOfWork,
    IMediator mediator,
    ILogger<UploadUserEventsCommandHandler> logger
) : IRequestHandler<UploadUserEventsCommand, UploadUserEventsResult>
{
    private static readonly JsonSerializerOptions JsonOptions = new()
    {
        PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
        PropertyNameCaseInsensitive = true,
        Converters = { new JsonStringEnumConverter(JsonNamingPolicy.CamelCase) },
    };

    public async Task<UploadUserEventsResult> Handle(
        UploadUserEventsCommand request,
        CancellationToken cancellationToken
    )
    {
        var user = await unitOfWork.Users.GetByIdAsync(request.UserId);

        if (user == null)
        {
            throw new DomainException("Account has been deleted", 409, ErrorCodes.AccountDeleted);
        }

        if (user.ResetAt != null && request.Events.Any(e => e.CreatedAt < user.ResetAt))
        {
            throw new DomainException(
                "Account was reset, client must wipe local state and resync",
                409,
                ErrorCodes.ResetRequired
            );
        }

        var events = request.Events;
        if (user.ResetAt != null)
        {
            var preResetCount = events.Count(e => e.CreatedAt < user.ResetAt);
            if (preResetCount > 0)
            {
                logger.LogWarning(
                    "UploadUserEvents: dropped {Count} pre-reset event(s) for user {UserId}; barrier should have rejected the batch",
                    preResetCount,
                    request.UserId
                );
                events = events.Where(e => e.CreatedAt >= user.ResetAt).ToList();
            }
        }

        var confirmedIds = new List<string>();

        // Processors that do not touch User run first and independently.
        confirmedIds.AddRange(await ProcessPremadeHabitStatsAsync(events, cancellationToken));
        confirmedIds.AddRange(await ProcessPremadeGoalStatsAsync(events, cancellationToken));

        confirmedIds.AddRange(await ProcessGrantRewardEventsAsync(events, user, cancellationToken));
        confirmedIds.AddRange(ProcessChecklistCompletedEvents(events, user));
        confirmedIds.AddRange(ProcessUsernameChangedEvents(events, user));
        confirmedIds.AddRange(ProcessIdentityAttributesUpdatedEvents(events, user));
        confirmedIds.AddRange(ProcessRealLifeStatsUpdatedEvents(events, user));

        await unitOfWork.Users.UpdateRangeAsync([user]);
        await unitOfWork.CompleteAsync();

        return new UploadUserEventsResult { ConfirmedIds = confirmedIds };
    }

    // Generic helper for the deserialize, validate, map, send pattern
    // used by all JSON based event processors.
    private async Task<List<string>> DeserializeAndProcessEventsAsync<TData, TEvent>(
        List<UserEventData> events,
        UserEventType eventType,
        Func<TData, bool> isValid,
        Func<string, TData, TEvent> mapToEvent,
        Func<List<TEvent>, CancellationToken, Task<List<string>>> processAsync,
        string eventName,
        CancellationToken cancellationToken
    )
    {
        var filtered = events.Where(e => e.EventType == eventType);
        var structuredEvents = new List<TEvent>();

        foreach (var userEvent in filtered)
        {
            try
            {
                var data = JsonSerializer.Deserialize<TData>(userEvent.EventData, JsonOptions);

                if (data == null || !isValid(data))
                {
                    logger.LogWarning(
                        "Failed to deserialize {EventName} event or missing required fields. EventId: {EventId}, EventData: {EventData}",
                        eventName,
                        userEvent.Id,
                        userEvent.EventData
                    );
                    continue;
                }

                structuredEvents.Add(mapToEvent(userEvent.Id, data));
            }
            catch (Exception ex)
            {
                logger.LogError(
                    ex,
                    "Failed to deserialize {EventName} event. EventId: {EventId}, EventData: {EventData}",
                    eventName,
                    userEvent.Id,
                    userEvent.EventData
                );
            }
        }

        if (!structuredEvents.Any())
        {
            return new List<string>();
        }

        return await processAsync(structuredEvents, cancellationToken);
    }
}
