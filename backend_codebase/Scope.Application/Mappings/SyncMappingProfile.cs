using AutoMapper;
using Scope.Application.DataContracts;
using Scope.Domain.Entities.Achievements;
using Scope.Domain.Entities.AdventureBoard;
using Scope.Domain.Entities.Arena;
using Scope.Domain.Entities.Battle;
using Scope.Domain.Entities.Checklist;
using Scope.Domain.Entities.Goals;
using Scope.Domain.Entities.Habits;
using Scope.Domain.Entities.Inventory;
using Scope.Domain.Entities.Journal;
using Scope.Domain.Entities.Monsters;
using Scope.Domain.Entities.Projects;
using Scope.Domain.Entities.Soldiers;
using Scope.Domain.Entities.Tasks;
using Scope.Domain.Entities.TimePeriods;
using Scope.Domain.Entities.Users;
using Scope.Domain.Entities.WhatsNew;

namespace Scope.Application.Mappings;

// Sync mappings: Data ↔ Domain Model.
public class SyncMappingProfile : Profile
{
    public SyncMappingProfile()
    {
        CreateMap<TaskData, TaskModel>().ReverseMap();
        CreateMap<TimePeriodData, TimePeriod>().ReverseMap();
        CreateMap<HabitUnitData, HabitUnit>().ReverseMap();
        CreateMap<PremadeHabitData, PremadeHabit>().ReverseMap();
        CreateMap<HabitCompletionLogData, HabitCompletionLog>().ReverseMap();
        CreateMap<HabitCompletionProjectionData, HabitCompletionProjection>().ReverseMap();

        CreateMap<SoldierData, Soldier>().ReverseMap();

        CreateMap<UserAchievementData, UserAchievement>().ReverseMap();

        CreateMap<JournalEntryData, JournalEntry>().ReverseMap();

        CreateMap<GoalData, Goal>().ReverseMap();
        CreateMap<GoalHabitConnectorData, GoalHabitConnector>().ReverseMap();
        CreateMap<TaskGoalConnectorData, TaskGoalConnector>().ReverseMap();

        CreateMap<InfocardData, Infocard>().ReverseMap();

        // Receive only.
        CreateMap<PremadeGoal, PremadeGoalData>();
        CreateMap<PremadeTask, PremadeTaskData>();
        CreateMap<PremadeGoalHabitConnector, PremadeGoalHabitConnectorData>();
        CreateMap<PremadeInfocard, PremadeInfocardData>();
        CreateMap<PremadeGoalGuidedJournal, PremadeGoalGuidedJournalData>();

        // Questions is JSON in the domain model, List<string> on the wire.
        CreateMap<GuidedJournalQuestionSet, GuidedJournalQuestionSetData>()
            .ForMember(
                dest => dest.Questions,
                opt =>
                    opt.MapFrom(src =>
                        System.Text.Json.JsonSerializer.Deserialize<List<string>>(
                            src.Questions,
                            (System.Text.Json.JsonSerializerOptions?)null
                        ) ?? new List<string>()
                    )
            )
            .ForMember(
                dest => dest.TargetedTimePeriodTypes,
                opt =>
                    opt.MapFrom(src =>
                        src.TargetedTimePeriodTypes != null
                            ? System.Text.Json.JsonSerializer.Deserialize<List<string>>(
                                src.TargetedTimePeriodTypes,
                                (System.Text.Json.JsonSerializerOptions?)null
                            )
                            : null
                    )
            );

        // Read-only from the client.
        CreateMap<WhatsNewItem, WhatsNewItemData>();

        CreateMap<ProjectData, Project>().ReverseMap();

        CreateMap<HabitData, Habit>().ReverseMap();
        CreateMap<HabitIntervalData, HabitInterval>().ReverseMap();

        // Gold/Exp/Silver ledgers are backend-authoritative, never synced, no
        // Data wire type.

        CreateMap<ChecklistItemData, ChecklistItem>().ReverseMap();

        // User → UserData is read-only on sync. EncryptedEncryptionKey and
        // HmacKey have their own endpoints and must not leak into sync.
        CreateMap<User, UserData>()
            .ForMember(dest => dest.EncryptedEncryptionKey, opt => opt.Ignore())
            .ForSourceMember(src => src.HmacKey, opt => opt.DoNotValidate());

        CreateMap<ItemInstanceData, ItemInstance>().ReverseMap();
        CreateMap<InventoryEntryData, InventoryEntry>().ReverseMap();
        CreateMap<EquippedItemData, EquippedItem>().ReverseMap();
        CreateMap<DailyShopItemData, DailyShopItem>().ReverseMap();
        CreateMap<WishlistItemData, WishlistItem>().ReverseMap();

        CreateMap<AdventureQuestData, AdventureQuest>().ReverseMap();

        CreateMap<ArenaFightData, ArenaFight>().ReverseMap();

        CreateMap<DungeonFightData, DungeonFight>().ReverseMap();

        // Receive only.
        CreateMap<PremadeMonster, PremadeMonsterData>();
        CreateMap<PremadeDungeon, PremadeDungeonData>();
        CreateMap<PremadeDungeonEncounter, PremadeDungeonEncounterData>();
        CreateMap<PremadeDungeonMonster, PremadeDungeonMonsterData>();
        CreateMap<PremadeDungeonRequiredHabit, PremadeDungeonRequiredHabitData>();

        CreateMap<AdventureQuestMonster, AdventureQuestMonsterData>().ReverseMap();
    }
}
