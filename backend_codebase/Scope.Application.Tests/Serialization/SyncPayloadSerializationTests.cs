using System.Text.Json;
using System.Text.Json.Serialization;
using Scope.Application.DataContracts;
using Scope.Domain.Entities;
using Scope.Domain.Entities.Achievements;
using Scope.Domain.Entities.AdventureBoard;
using Scope.Domain.Entities.Events;
using Scope.Domain.Entities.Habits;
using Scope.Domain.Entities.Journal;
using Scope.Domain.Entities.Tasks;

namespace Scope.Application.Tests.Serialization;

// Checks that the sync payload JSON matches what the Flutter client
// expects, camelCase fields, enums as strings, ISO 8601 dates.
public class SyncPayloadSerializationTests
{
    private static readonly JsonSerializerOptions Options = new()
    {
        PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
        Converters = { new JsonStringEnumConverter(JsonNamingPolicy.CamelCase) },
    };

    [Fact]
    public void ShouldSerializeEnumsAsLowercaseCamelCaseStrings()
    {
        var task = new TaskData
        {
            Id = "t-1",
            UserId = "user-1",
            Name = "Test",
            Description = "Desc",
            Priority = TaskPriorityType.Normal,
            Difficulty = 1,
            IsCompleted = false,
            TimePeriodId = "tp-1",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

        var json = JsonSerializer.Serialize(task, Options);

        json.Should().Contain("\"priority\":\"normal\"");
    }

    [Fact]
    public void ShouldSerializePropertiesAsCamelCase()
    {
        var task = new TaskData
        {
            Id = "t-1",
            UserId = "user-1",
            Name = "Test",
            Description = "Desc",
            Priority = TaskPriorityType.Low,
            Difficulty = 1,
            IsCompleted = false,
            TimePeriodId = "tp-1",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

        var json = JsonSerializer.Serialize(task, Options);

        json.Should().Contain("\"userId\":");
        json.Should().Contain("\"timePeriodId\":");
        json.Should().Contain("\"isCompleted\":");
        json.Should().Contain("\"isDeleted\":");
        json.Should().Contain("\"parentTaskId\":");
        json.Should().Contain("\"projectId\":");
        json.Should().NotContain("\"UserId\":");
        json.Should().NotContain("\"TimePeriodId\":");
    }

    [Fact]
    public void ShouldRoundTripTaskData_ThroughJsonSerialization()
    {
        var original = new TaskData
        {
            Id = "t-1",
            UserId = "user-1",
            Name = "Important Task",
            Description = "A critical task",
            Priority = TaskPriorityType.Critical,
            Difficulty = 8,
            IsCompleted = true,
            TimePeriodId = "tp-1",
            ParentTaskId = "t-parent",
            ProjectId = "proj-1",
            SortOrder = 5,
            CreatedAt = new DateTime(2026, 2, 1, 12, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 2, 15, 14, 30, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var json = JsonSerializer.Serialize(original, Options);
        var deserialized = JsonSerializer.Deserialize<TaskData>(json, Options);

        deserialized.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldHandleNullableFieldsCorrectly()
    {
        var task = new TaskData
        {
            Id = "t-1",
            UserId = null,
            Name = "Test",
            Description = "Desc",
            Priority = TaskPriorityType.Normal,
            Difficulty = 1,
            IsCompleted = false,
            TimePeriodId = "tp-1",
            ParentTaskId = null,
            ProjectId = null,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

        var json = JsonSerializer.Serialize(task, Options);
        var deserialized = JsonSerializer.Deserialize<TaskData>(json, Options);

        deserialized!.UserId.Should().BeNull();
        deserialized.ParentTaskId.Should().BeNull();
        deserialized.ProjectId.Should().BeNull();
    }

    [Theory]
    [InlineData("premadeHabitChange", UserEventType.PremadeHabitChange)]
    [InlineData("grantReward", UserEventType.GrantReward)]
    [InlineData("checklistCompleted", UserEventType.ChecklistCompleted)]
    [InlineData("usernameChanged", UserEventType.UsernameChanged)]
    [InlineData("identityAttributesUpdated", UserEventType.IdentityAttributesUpdated)]
    [InlineData("realLifeStatsUpdated", UserEventType.RealLifeStatsUpdated)]
    public void ShouldDeserializeUserEventType_FromClientCamelCaseFormat(
        string clientValue,
        UserEventType expected
    )
    {
        var json = $$"""{"eventType":"{{clientValue}}"}""";
        var result = JsonSerializer.Deserialize<JsonEventTypeWrapper>(json, Options);
        result!.EventType.Should().Be(expected);
    }

    [Fact]
    public void ShouldSerializeDateTimeAsIso8601()
    {
        var project = new ProjectData
        {
            Id = "proj-1",
            UserId = "user-1",
            Name = "Test",
            Description = "Desc",
            CreatedAt = new DateTime(2026, 2, 15, 10, 30, 45, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 2, 15, 10, 30, 45, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var json = JsonSerializer.Serialize(project, Options);

        // System.Text.Json serializes DateTime as ISO 8601 by default
        json.Should().Contain("2026-02-15T10:30:45");
    }

    [Theory]
    [InlineData("pastHabitCompletion", RewardReason.PastHabitCompletion)]
    [InlineData("habitCompletion", RewardReason.HabitCompletion)]
    [InlineData("goalCompletion", RewardReason.GoalCompletion)]
    [InlineData("journalEntryCreation", RewardReason.JournalEntryCreation)]
    [InlineData("shopPurchase", RewardReason.ShopPurchase)]
    [InlineData("questCompletion", RewardReason.QuestCompletion)]
    [InlineData("sellItem", RewardReason.SellItem)]
    [InlineData("arenaVictory", RewardReason.ArenaVictory)]
    [InlineData("arenaEntryPurchase", RewardReason.ArenaEntryPurchase)]
    [InlineData("shopReroll", RewardReason.ShopReroll)]
    [InlineData("questRetry", RewardReason.QuestRetry)]
    [InlineData("checklistCompletion", RewardReason.ChecklistCompletion)]
    [InlineData("achievementCompletion", RewardReason.AchievementCompletion)]
    [InlineData("earlySubGoalUnlock", RewardReason.EarlySubGoalUnlock)]
    [InlineData("infocardCompletion", RewardReason.InfocardCompletion)]
    [InlineData("dungeonVictory", RewardReason.DungeonVictory)]
    public void ShouldRoundTripRewardReason(string clientValue, RewardReason expected)
    {
        var json = $$"""{"reason":"{{clientValue}}"}""";
        var result = JsonSerializer.Deserialize<JsonRewardReasonWrapper>(json, Options);
        result!.Reason.Should().Be(expected);

        var serialized = JsonSerializer.Serialize(result, Options);
        serialized.Should().Contain($"\"reason\":\"{clientValue}\"");
    }

    [Theory]
    [InlineData("bossFightOnly", AdventureQuestTier.BossFightOnly)]
    [InlineData("multiPhase", AdventureQuestTier.MultiPhase)]
    public void ShouldRoundTripAdventureQuestTier(string clientValue, AdventureQuestTier expected)
    {
        var json = $$"""{"tier":"{{clientValue}}"}""";
        var result = JsonSerializer.Deserialize<JsonAdventureQuestTierWrapper>(json, Options);
        result!.Tier.Should().Be(expected);

        var serialized = JsonSerializer.Serialize(result, Options);
        serialized.Should().Contain($"\"tier\":\"{clientValue}\"");
    }

    [Theory]
    [InlineData("stats", AchievementCategory.Stats)]
    [InlineData("tasks", AchievementCategory.Tasks)]
    [InlineData("habits", AchievementCategory.Habits)]
    [InlineData("goals", AchievementCategory.Goals)]
    [InlineData("battle", AchievementCategory.Battle)]
    [InlineData("arena", AchievementCategory.Arena)]
    [InlineData("dungeons", AchievementCategory.Dungeons)]
    [InlineData("quests", AchievementCategory.Quests)]
    [InlineData("journal", AchievementCategory.Journal)]
    [InlineData("soldiers", AchievementCategory.Soldiers)]
    [InlineData("misc", AchievementCategory.Misc)]
    public void ShouldRoundTripAchievementCategory(string clientValue, AchievementCategory expected)
    {
        var json = $$"""{"category":"{{clientValue}}"}""";
        var result = JsonSerializer.Deserialize<JsonAchievementCategoryWrapper>(json, Options);
        result!.Category.Should().Be(expected);

        var serialized = JsonSerializer.Serialize(result, Options);
        serialized.Should().Contain($"\"category\":\"{clientValue}\"");
    }

    [Theory]
    [InlineData("normalWrite", JournalEntryPurpose.NormalWrite)]
    [InlineData("plan", JournalEntryPurpose.Plan)]
    [InlineData("retrospection", JournalEntryPurpose.Retrospection)]
    public void ShouldRoundTripJournalEntryPurpose(string clientValue, JournalEntryPurpose expected)
    {
        var json = $$"""{"purpose":"{{clientValue}}"}""";
        var result = JsonSerializer.Deserialize<JsonJournalEntryPurposeWrapper>(json, Options);
        result!.Purpose.Should().Be(expected);

        var serialized = JsonSerializer.Serialize(result, Options);
        serialized.Should().Contain($"\"purpose\":\"{clientValue}\"");
    }

    [Theory]
    [InlineData("fitness", HabitCategoryType.Fitness)]
    [InlineData("social", HabitCategoryType.Social)]
    [InlineData("mindfulness", HabitCategoryType.Mindfulness)]
    [InlineData("learning", HabitCategoryType.Learning)]
    [InlineData("finance", HabitCategoryType.Finance)]
    [InlineData("work", HabitCategoryType.Work)]
    [InlineData("nutrition", HabitCategoryType.Nutrition)]
    [InlineData("health", HabitCategoryType.Health)]
    [InlineData("other", HabitCategoryType.Other)]
    [InlineData("wrath", HabitCategoryType.Wrath)]
    [InlineData("pride", HabitCategoryType.Pride)]
    [InlineData("sloth", HabitCategoryType.Sloth)]
    [InlineData("lust", HabitCategoryType.Lust)]
    [InlineData("gluttony", HabitCategoryType.Gluttony)]
    [InlineData("envy", HabitCategoryType.Envy)]
    [InlineData("greed", HabitCategoryType.Greed)]
    [InlineData("otherDemon", HabitCategoryType.OtherDemon)]
    public void ShouldRoundTripHabitCategoryType(string clientValue, HabitCategoryType expected)
    {
        var json = $$"""{"categoryType":"{{clientValue}}"}""";
        var result = JsonSerializer.Deserialize<JsonHabitCategoryTypeWrapper>(json, Options);
        result!.CategoryType.Should().Be(expected);

        var serialized = JsonSerializer.Serialize(result, Options);
        serialized.Should().Contain($"\"categoryType\":\"{clientValue}\"");
    }

    // --- Helper records for enum deserialization testing ---

    // Helper record used by the enum deserialization test.
    private record JsonEventTypeWrapper
    {
        public required UserEventType EventType { get; init; }
    }

    private record JsonRewardReasonWrapper
    {
        public required RewardReason Reason { get; init; }
    }

    private record JsonAdventureQuestTierWrapper
    {
        public required AdventureQuestTier Tier { get; init; }
    }

    private record JsonAchievementCategoryWrapper
    {
        public required AchievementCategory Category { get; init; }
    }

    private record JsonJournalEntryPurposeWrapper
    {
        public required JournalEntryPurpose Purpose { get; init; }
    }

    private record JsonHabitCategoryTypeWrapper
    {
        public required HabitCategoryType CategoryType { get; init; }
    }
}
