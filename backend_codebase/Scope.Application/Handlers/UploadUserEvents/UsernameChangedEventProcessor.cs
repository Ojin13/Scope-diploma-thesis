using System.Text.Json;
using Microsoft.Extensions.Logging;
using Scope.Domain.Entities.Events;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.UploadUserEvents;

public partial class UploadUserEventsCommandHandler
{
    private record UsernameChangedPayload
    {
        public required string Username { get; init; }
    }

    private List<string> ProcessUsernameChangedEvents(List<UserEventData> events, User user)
    {
        var filtered = events.Where(e => e.EventType == UserEventType.UsernameChanged).ToList();

        if (!filtered.Any())
        {
            return new List<string>();
        }

        // Only the last event matters, the final username wins.
        var lastEvent = filtered.Last();

        try
        {
            var payload = JsonSerializer.Deserialize<UsernameChangedPayload>(
                lastEvent.EventData,
                JsonOptions
            );

            if (payload == null || string.IsNullOrWhiteSpace(payload.Username))
            {
                logger.LogWarning(
                    "Failed to deserialize username changed event or missing username. EventId: {EventId}, EventData: {EventData}",
                    lastEvent.Id,
                    lastEvent.EventData
                );
                return new List<string>();
            }

            user.UserName = payload.Username;
            user.UpdatedAt = DateTime.UtcNow;

            logger.LogInformation(
                "Updated username for user {UserId} to {UserName}",
                user.Id,
                payload.Username
            );
        }
        catch (Exception ex)
        {
            logger.LogError(
                ex,
                "Failed to deserialize username changed event. EventId: {EventId}, EventData: {EventData}",
                lastEvent.Id,
                lastEvent.EventData
            );
            return new List<string>();
        }

        return filtered.Select(e => e.Id).ToList();
    }
}
