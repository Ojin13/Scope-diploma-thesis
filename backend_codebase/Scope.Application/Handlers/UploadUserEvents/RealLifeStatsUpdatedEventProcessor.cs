using System.Text.Json;
using Microsoft.Extensions.Logging;
using Scope.Domain.Entities.Events;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.UploadUserEvents;

public partial class UploadUserEventsCommandHandler
{
    private record RealLifeStatsPayload
    {
        public required int RealLifeStrength { get; init; }
        public required int RealLifeIntelligence { get; init; }
        public required int RealLifeSocial { get; init; }
        public required int RealLifeVitality { get; init; }
        public required int RealLifeClarity { get; init; }
        public required int RealLifeCharisma { get; init; }
        public required int RealLifeWillpower { get; init; }
    }

    private List<string> ProcessRealLifeStatsUpdatedEvents(List<UserEventData> events, User user)
    {
        var filtered = events
            .Where(e => e.EventType == UserEventType.RealLifeStatsUpdated)
            .ToList();

        if (!filtered.Any())
        {
            return new List<string>();
        }

        // Only the last event matters, the final values win.
        var lastEvent = filtered.Last();

        try
        {
            var payload = JsonSerializer.Deserialize<RealLifeStatsPayload>(
                lastEvent.EventData,
                JsonOptions
            );

            if (payload == null)
            {
                logger.LogWarning(
                    "Failed to deserialize real-life stats event. EventId: {EventId}, EventData: {EventData}",
                    lastEvent.Id,
                    lastEvent.EventData
                );
                return new List<string>();
            }

            user.RealLifeStrength = payload.RealLifeStrength;
            user.RealLifeIntelligence = payload.RealLifeIntelligence;
            user.RealLifeSocial = payload.RealLifeSocial;
            user.RealLifeVitality = payload.RealLifeVitality;
            user.RealLifeClarity = payload.RealLifeClarity;
            user.RealLifeCharisma = payload.RealLifeCharisma;
            user.RealLifeWillpower = payload.RealLifeWillpower;
            user.UpdatedAt = DateTime.UtcNow;

            logger.LogInformation(
                "Updated real-life stats for user {UserId}: Str={Strength} Int={Intelligence} Soc={Social} Vit={Vitality} Cla={Clarity} Cha={Charisma} Wil={Willpower}",
                user.Id,
                payload.RealLifeStrength,
                payload.RealLifeIntelligence,
                payload.RealLifeSocial,
                payload.RealLifeVitality,
                payload.RealLifeClarity,
                payload.RealLifeCharisma,
                payload.RealLifeWillpower
            );
        }
        catch (Exception ex)
        {
            logger.LogError(
                ex,
                "Failed to deserialize real-life stats event. EventId: {EventId}, EventData: {EventData}",
                lastEvent.Id,
                lastEvent.EventData
            );
            return new List<string>();
        }

        return filtered.Select(e => e.Id).ToList();
    }
}
