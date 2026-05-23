using System.Text.Json;
using Microsoft.Extensions.Logging;
using Scope.Domain.Entities.Events;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.UploadUserEvents;

public partial class UploadUserEventsCommandHandler
{
    private const int LevelBaseXp = 50;
    private const int MaxStatValue = 99;
    private const int SkillPointsPerLevel = 3;

    private record IdentityAttributesPayload
    {
        public required int Armor { get; init; }
        public required int Strength { get; init; }
        public required int Intelligence { get; init; }
        public required int Speed { get; init; }
        public required int Luck { get; init; }
        public required int Vitality { get; init; }
    }

    private static (
        int Armor,
        int Strength,
        int Intelligence,
        int Speed,
        int Luck,
        int Vitality
    ) GetBaselineStats(AvatarClass avatarClass) =>
        avatarClass switch
        {
            AvatarClass.Knight => (5, 3, 1, 2, 1, 5),
            AvatarClass.Wizard => (1, 2, 9, 2, 2, 1),
            AvatarClass.Archer => (2, 3, 1, 3, 5, 3),
            AvatarClass.Rogue => (1, 3, 1, 6, 3, 3),
            _ => throw new ArgumentOutOfRangeException(
                nameof(avatarClass),
                avatarClass,
                "Unknown avatar class"
            ),
        };

    private static int CalculateLevelFromExperience(int totalExperience)
    {
        if (totalExperience <= 0)
        {
            return 1;
        }

        var discriminant = 1.0 + (8.0 * totalExperience / LevelBaseXp);
        var level = (int)Math.Floor((1.0 + Math.Sqrt(discriminant)) / 2.0);
        return Math.Max(1, level);
    }

    private List<string> ProcessIdentityAttributesUpdatedEvents(
        List<UserEventData> events,
        User user
    )
    {
        var filtered = events
            .Where(e => e.EventType == UserEventType.IdentityAttributesUpdated)
            .ToList();

        if (!filtered.Any())
        {
            return new List<string>();
        }

        if (user.AvatarClass == null)
        {
            logger.LogWarning(
                "Cannot validate identity attributes: user {UserId} has no avatar class",
                user.Id
            );
            return new List<string>();
        }

        // Only the last event matters, the final allocation wins.
        var lastEvent = filtered.Last();

        try
        {
            var payload = JsonSerializer.Deserialize<IdentityAttributesPayload>(
                lastEvent.EventData,
                JsonOptions
            );

            if (payload == null)
            {
                logger.LogWarning(
                    "Failed to deserialize identity attributes event. EventId: {EventId}, EventData: {EventData}",
                    lastEvent.Id,
                    lastEvent.EventData
                );
                return new List<string>();
            }

            var baseline = GetBaselineStats(user.AvatarClass.Value);
            var level = CalculateLevelFromExperience(user.ExpAmount);
            var totalSkillPoints = Math.Max(0, (level - 1) * SkillPointsPerLevel);

            // Each stat must be between baseline and max.
            if (
                payload.Armor < baseline.Armor
                || payload.Strength < baseline.Strength
                || payload.Intelligence < baseline.Intelligence
                || payload.Speed < baseline.Speed
                || payload.Luck < baseline.Luck
                || payload.Vitality < baseline.Vitality
            )
            {
                logger.LogWarning(
                    "Identity attributes validation failed for user {UserId}: values below baseline. "
                        + "Payload: A={Armor} S={Strength} I={Intelligence} Sp={Speed} L={Luck} V={Vitality}, "
                        + "Baseline: A={BaseArmor} S={BaseStrength} I={BaseIntelligence} Sp={BaseSpeed} L={BaseLuck} V={BaseVitality}",
                    user.Id,
                    payload.Armor,
                    payload.Strength,
                    payload.Intelligence,
                    payload.Speed,
                    payload.Luck,
                    payload.Vitality,
                    baseline.Armor,
                    baseline.Strength,
                    baseline.Intelligence,
                    baseline.Speed,
                    baseline.Luck,
                    baseline.Vitality
                );
                return new List<string>();
            }

            if (
                payload.Armor > MaxStatValue
                || payload.Strength > MaxStatValue
                || payload.Intelligence > MaxStatValue
                || payload.Speed > MaxStatValue
                || payload.Luck > MaxStatValue
                || payload.Vitality > MaxStatValue
            )
            {
                logger.LogWarning(
                    "Identity attributes validation failed for user {UserId}: values exceed max value {MaxStat}. "
                        + "Payload: A={Armor} S={Strength} I={Intelligence} Sp={Speed} L={Luck} V={Vitality}",
                    user.Id,
                    MaxStatValue,
                    payload.Armor,
                    payload.Strength,
                    payload.Intelligence,
                    payload.Speed,
                    payload.Luck,
                    payload.Vitality
                );
                return new List<string>();
            }

            var spentSkillPoints =
                (payload.Armor - baseline.Armor)
                + (payload.Strength - baseline.Strength)
                + (payload.Intelligence - baseline.Intelligence)
                + (payload.Speed - baseline.Speed)
                + (payload.Luck - baseline.Luck)
                + (payload.Vitality - baseline.Vitality);

            if (spentSkillPoints > totalSkillPoints)
            {
                logger.LogWarning(
                    "Identity attributes validation failed for user {UserId}: spent {SpentPoints} skill points "
                        + "but only {AvailablePoints} available (level {Level}, XP {XP})",
                    user.Id,
                    spentSkillPoints,
                    totalSkillPoints,
                    level,
                    user.ExpAmount
                );
                return new List<string>();
            }

            // Validation passed, apply the new identity attributes.
            user.Armor = payload.Armor;
            user.Strength = payload.Strength;
            user.Intelligence = payload.Intelligence;
            user.Speed = payload.Speed;
            user.Luck = payload.Luck;
            user.Vitality = payload.Vitality;
            user.UpdatedAt = DateTime.UtcNow;

            logger.LogInformation(
                "Updated identity attributes for user {UserId}: A={Armor} S={Strength} I={Intelligence} Sp={Speed} L={Luck} V={Vitality}",
                user.Id,
                payload.Armor,
                payload.Strength,
                payload.Intelligence,
                payload.Speed,
                payload.Luck,
                payload.Vitality
            );
        }
        catch (Exception ex)
        {
            logger.LogError(
                ex,
                "Failed to deserialize identity attributes event. EventId: {EventId}, EventData: {EventData}",
                lastEvent.Id,
                lastEvent.EventData
            );
            return new List<string>();
        }

        return filtered.Select(e => e.Id).ToList();
    }
}
