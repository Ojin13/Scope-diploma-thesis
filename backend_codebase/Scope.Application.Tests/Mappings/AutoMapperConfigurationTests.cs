using AutoMapper;
using Scope.Application.DataContracts;
using Scope.Application.Mappings;
using Scope.Domain.Entities.AdventureBoard;
using Scope.Domain.Entities.Battle;
using Scope.Domain.Entities.Goals;
using Scope.Domain.Entities.Habits;
using Scope.Domain.Entities.Journal;
using Scope.Domain.Entities.Monsters;
using Scope.Domain.Entities.Projects;
using Scope.Domain.Entities.Soldiers;
using Scope.Domain.Entities.TimePeriods;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Tests.Mappings;

public class AutoMapperConfigurationTests
{
    private readonly IMapper _mapper;

    public AutoMapperConfigurationTests()
    {
        var config = new MapperConfiguration(cfg => cfg.AddProfile<SyncMappingProfile>());
        _mapper = config.CreateMapper();
    }

    [Fact]
    public void SyncMappingProfile_ShouldHaveValidConfiguration()
    {
        // Arrange
        var config = new MapperConfiguration(cfg => cfg.AddProfile<SyncMappingProfile>());

        // Act & Assert
        config.AssertConfigurationIsValid();
    }

    // --- Standard bidirectional round-trip tests (Data → Domain → Data) ---

    [Fact]
    public void ShouldRoundTrip_TimePeriodData()
    {
        var original = new TimePeriodData
        {
            Id = "tp-1",
            TimeValue = new DateTime(2026, 2, 1, 0, 0, 0, DateTimeKind.Utc),
            TimePeriodType = TimePeriodType.Month,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<TimePeriod>(original);
        var mapped = _mapper.Map<TimePeriodData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldRoundTrip_HabitUnitData()
    {
        var original = new HabitUnitData
        {
            Id = "hu-1",
            UserId = "user-1",
            Name = "Minutes",
            UnitType = UnitType.Time,
            IsGlobal = false,
            IsArchived = false,
            IsTemplate = true,
            IsClonedFromPremade = true,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<HabitUnit>(original);
        var mapped = _mapper.Map<HabitUnitData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldRoundTrip_PremadeHabitData()
    {
        var original = new PremadeHabitData
        {
            Id = "pmh-1",
            Name = "Daily Run",
            Description = "Run every day",
            IsBadHabit = false,
            AcceptedUnitType = UnitType.Time,
            UnitId = "hu-1",
            IntervalId = "hi-1",
            CategoryType = HabitCategoryType.Fitness,
            IconCode = "0xe001",
            BannerImageLocalPath = "path/to/banner",
            CustomBannerImageFilename = "banner.jpg",
            NumberOfUsers = 42,
            IsArchived = false,
            IsGoalExclusive = false,
            AuthorId = "user-1",
            StatStrength = 5,
            StatIntelligence = 2,
            StatSocial = 1,
            StatVitality = 8,
            StatClarity = 3,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<PremadeHabit>(original);
        var mapped = _mapper.Map<PremadeHabitData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldRoundTrip_HabitCompletionLogData()
    {
        var original = new HabitCompletionLogData
        {
            Id = "hcl-1",
            UserId = "user-1",
            HabitId = "h-1",
            UnitId = "hu-1",
            IntervalId = "hi-1",
            LogTime = new DateTime(2026, 2, 10, 14, 30, 0, DateTimeKind.Utc),
            LogValue = 45.5,
            LogNote = "Great session",
            GainedExperience = 100,
            GainedStrength = 5,
            GainedIntelligence = null,
            GainedSocial = 2,
            GainedVitality = 3,
            GainedClarity = null,
            LogPrice = 0,
            WonTimerBattle = true,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<HabitCompletionLog>(original);
        var mapped = _mapper.Map<HabitCompletionLogData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldRoundTrip_HabitCompletionProjectionData()
    {
        var original = new HabitCompletionProjectionData
        {
            Id = "hcp-1",
            PremadeHabitId = "pmh-1",
            ProjectionValue = 365,
            ProjectionDescription = "One year of daily running",
            TimePeriod = ProjectionTimePeriod.Year,
            Variant = ProjectionVariant.Ideal,
            UnitId = "hu-1",
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<HabitCompletionProjection>(original);
        var mapped = _mapper.Map<HabitCompletionProjectionData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldRoundTrip_SoldierData()
    {
        var original = new SoldierData
        {
            Id = "s-1",
            UserId = "user-1",
            HabitId = "h-1",
            Name = "Knight",
            SoldierClass = SoldierClassType.Knight,
            Armor = 10,
            Strength = 15,
            Intelligence = 5,
            Speed = 8,
            Luck = 3,
            Vitality = 12,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<Soldier>(original);
        var mapped = _mapper.Map<SoldierData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Theory]
    [InlineData(JournalEntryPurpose.NormalWrite)]
    [InlineData(JournalEntryPurpose.Plan)]
    [InlineData(JournalEntryPurpose.Retrospection)]
    public void ShouldRoundTrip_JournalEntryData_WithPurpose(JournalEntryPurpose purpose)
    {
        var original = new JournalEntryData
        {
            Id = "je-1",
            UserId = "user-1",
            Headline = "Good day",
            Content = "Today was productive",
            TimePeriodId = "tp-1",
            Purpose = purpose,
            GuidedJournalQuestionSetId = "gj-1",
            GoalId = "g-1",
            GainedStrength = 3,
            GainedIntelligence = 2,
            GainedSocial = 1,
            GainedVitality = 4,
            GainedClarity = 5,
            GainedCharisma = 2,
            GainedWillpower = 3,
            AiAnalyzedAtUtc = new DateTime(2026, 1, 10, 0, 0, 0, DateTimeKind.Utc),
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<JournalEntry>(original);
        var mapped = _mapper.Map<JournalEntryData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldRoundTrip_GoalData()
    {
        var original = new GoalData
        {
            Id = "g-1",
            UserId = "user-1",
            Name = "Get Fit",
            Description = "Improve fitness",
            TimePeriodId = "tp-1",
            CategoryType = GoalCategoryType.Fitness,
            IsCompleted = false,
            Started = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            ParentGoalId = null,
            Deadline = new DateTime(2026, 6, 1, 0, 0, 0, DateTimeKind.Utc),
            PremadeGoalId = "pg-1",
            AllowUnorderedCompletion = true,
            SortOrder = 2,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<Goal>(original);
        var mapped = _mapper.Map<GoalData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldRoundTrip_GoalHabitConnectorData()
    {
        var original = new GoalHabitConnectorData
        {
            Id = "ghc-1",
            UserId = "user-1",
            GoalId = "g-1",
            HabitId = "h-1",
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<GoalHabitConnector>(original);
        var mapped = _mapper.Map<GoalHabitConnectorData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldRoundTrip_TaskGoalConnectorData()
    {
        var original = new TaskGoalConnectorData
        {
            Id = "tgc-1",
            UserId = "user-1",
            GoalId = "g-1",
            TaskId = "t-1",
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<TaskGoalConnector>(original);
        var mapped = _mapper.Map<TaskGoalConnectorData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldRoundTrip_ProjectData()
    {
        var original = new ProjectData
        {
            Id = "proj-1",
            UserId = "user-1",
            Name = "Team Project",
            Description = "A project",
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<Project>(original);
        var mapped = _mapper.Map<ProjectData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldRoundTrip_HabitIntervalData()
    {
        var original = new HabitIntervalData
        {
            Id = "hi-1",
            UserId = "user-1",
            HabitId = "h-1",
            GoalIntervalType = GoalIntervalType.PerDay,
            ShowHabitIntervalType = ShowHabitIntervalType.Daily,
            ShowHabitOnDays = "1111111",
            StartDate = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            EndDate = null,
            CompletionGoal = 30.0,
            IsGlobal = false,
            HabitUnitId = "hu-1",
            GoalUnitId = "hu-2",
            IsTemplate = false,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<HabitInterval>(original);
        var mapped = _mapper.Map<HabitIntervalData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldRoundTrip_AdventureQuestData()
    {
        var original = new AdventureQuestData
        {
            Id = "aq-1",
            UserId = "user-1",
            Name = "Dragon's Lair",
            Description = "Defeat the dragon",
            TemplateId = "template-1",
            JourneyImagePath = "assets/quests/dragon.png",
            Tier = AdventureQuestTier.MultiPhase,
            MaxSoldiers = 4,
            HasSoldierPhase = true,
            TimerMinutes = 30,
            TimerEndTime = new DateTime(2026, 3, 1, 12, 0, 0, DateTimeKind.Utc),
            GoldReward = 150,
            IsCompleted = false,
            IsVictory = false,
            IsDefeated = false,
            RevealAt = new DateTime(2026, 2, 15, 8, 0, 0, DateTimeKind.Utc),
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<AdventureQuest>(original);
        var mapped = _mapper.Map<AdventureQuestData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldRoundTrip_AdventureQuestMonsterData()
    {
        var original = new AdventureQuestMonsterData
        {
            Id = "aqm-1",
            AdventureQuestId = "aq-1",
            PremadeMonsterId = "pm-1",
            UserId = "user-1",
            Level = 5,
            Position = 2,
            PowerScalar = 1.5,
            IsBoss = true,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<AdventureQuestMonster>(original);
        var mapped = _mapper.Map<AdventureQuestMonsterData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldRoundTrip_DungeonFightData()
    {
        var original = new DungeonFightData
        {
            Id = "df-1",
            UserId = "user-1",
            DungeonId = "dungeon-1",
            IsVictory = true,
            NumberOfAttempts = 5,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var domain = _mapper.Map<DungeonFight>(original);
        var mapped = _mapper.Map<DungeonFightData>(domain);

        mapped.Should().BeEquivalentTo(original);
    }

    [Fact]
    public void ShouldMap_GuidedJournalQuestionSetToData()
    {
        var domain = new GuidedJournalQuestionSet
        {
            Id = "gjqs-1",
            Name = "Daily Reflection",
            Description = "Reflect on your day",
            Questions =
                """["What went well?","What could improve?","What are you grateful for?"]""",
            ImagePath = "assets/journal/reflection.png",
            TargetedTimePeriodTypes = """["day","week"]""",
            IsForPlanning = false,
            IsForReflection = true,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var mapped = _mapper.Map<GuidedJournalQuestionSetData>(domain);

        mapped.Id.Should().Be("gjqs-1");
        mapped.Name.Should().Be("Daily Reflection");
        mapped.Description.Should().Be("Reflect on your day");
        mapped
            .Questions.Should()
            .BeEquivalentTo(
                new List<string>
                {
                    "What went well?",
                    "What could improve?",
                    "What are you grateful for?",
                }
            );
        mapped.ImagePath.Should().Be("assets/journal/reflection.png");
        mapped.TargetedTimePeriodTypes.Should().BeEquivalentTo(new List<string> { "day", "week" });
        mapped.IsForPlanning.Should().BeFalse();
        mapped.IsForReflection.Should().BeTrue();
    }

    [Fact]
    public void ShouldMap_GuidedJournalQuestionSet_WithNullTargetedTimePeriodTypes()
    {
        var domain = new GuidedJournalQuestionSet
        {
            Id = "gjqs-2",
            Name = "Seven Whys",
            Description = null,
            Questions = """["Why?"]""",
            ImagePath = null,
            TargetedTimePeriodTypes = null,
            IsForPlanning = true,
            IsForReflection = false,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var mapped = _mapper.Map<GuidedJournalQuestionSetData>(domain);

        mapped.TargetedTimePeriodTypes.Should().BeNullOrEmpty();
        mapped.IsForPlanning.Should().BeTrue();
        mapped.IsForReflection.Should().BeFalse();
    }

    // --- One-way mapping tests (Domain → Data) ---

    [Fact]
    public void ShouldMapUserToUserData()
    {
        var user = new User
        {
            Id = "user-1",
            UserName = "testuser",
            Email = "test@example.com",
            IsAnonymous = false,
            ProfilePictureFilename = "pic.jpg",
            EncryptedEncryptionKey = "encrypted-key",
            HmacKey = "dGVzdC1obWFjLWtleQ==",
            GoldAmount = 500,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var mapped = _mapper.Map<UserData>(user);

        mapped.Id.Should().Be("user-1");
        mapped.UserName.Should().Be("testuser");
        mapped.Email.Should().Be("test@example.com");
        mapped.IsAnonymous.Should().BeFalse();
        mapped.ProfilePictureFilename.Should().Be("pic.jpg");
        mapped
            .EncryptedEncryptionKey.Should()
            .BeNull("sensitive fields are excluded from sync mapping");
        mapped.GoldAmount.Should().Be(500);
    }

    [Fact]
    public void ShouldMapPremadeGoalToPremadeGoalData()
    {
        var premadeGoal = new PremadeGoal
        {
            Id = "pg-1",
            Name = "Fitness Journey",
            Description = "Get fit in 30 days",
            Difficulty = 3,
            CategoryType = GoalCategoryType.Fitness,

            TimePeriodType = TimePeriodType.Month,
            AllowUnorderedCompletion = false,
            NumberOfUsers = 100,
            BannerFilename = "banner.png",
            ParentPremadeGoalId = null,
            TimePeriodOffset = 0,
            SortOrder = 1,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var mapped = _mapper.Map<PremadeGoalData>(premadeGoal);

        mapped.Id.Should().Be("pg-1");
        mapped.Name.Should().Be("Fitness Journey");

        mapped.NumberOfUsers.Should().Be(100);
    }

    [Fact]
    public void ShouldMapPremadeTaskToPremadeTaskData()
    {
        var premadeTask = new PremadeTask
        {
            Id = "pt-1",
            Name = "Run 5K",
            Description = "Run a 5 kilometer distance",
            PremadeGoalId = "pg-1",
            ParentPremadeTaskId = null,
            SortOrder = 0,
            CreatedAt = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc),
            UpdatedAt = new DateTime(2026, 1, 15, 0, 0, 0, DateTimeKind.Utc),
            IsDeleted = false,
        };

        var mapped = _mapper.Map<PremadeTaskData>(premadeTask);

        mapped.Id.Should().Be("pt-1");
        mapped.Name.Should().Be("Run 5K");
        mapped.PremadeGoalId.Should().Be("pg-1");
    }
}
