using AutoMapper;
using Scope.Domain.Entities.Achievements;
using Scope.Domain.Entities.AdventureBoard;
using Scope.Domain.Entities.Arena;
using Scope.Domain.Entities.Battle;
using Scope.Domain.Entities.BugReports;
using Scope.Domain.Entities.Checklist;
using Scope.Domain.Entities.ExpLedger;
using Scope.Domain.Entities.Goals;
using Scope.Domain.Entities.GoldLedger;
using Scope.Domain.Entities.Habits;
using Scope.Domain.Entities.Inventory;
using Scope.Domain.Entities.Journal;
using Scope.Domain.Entities.KeyTransfer;
using Scope.Domain.Entities.Monsters;
using Scope.Domain.Entities.Projects;
using Scope.Domain.Entities.SilverLedger;
using Scope.Domain.Entities.Soldiers;
using Scope.Domain.Entities.Tasks;
using Scope.Domain.Entities.TimePeriods;
using Scope.Domain.Entities.Users;
using Scope.Domain.Entities.WhatsNew;
using Scope.Infrastructure.Entities.Achievements;
using Scope.Infrastructure.Entities.AdventureBoard;
using Scope.Infrastructure.Entities.Arena;
using Scope.Infrastructure.Entities.Battle;
using Scope.Infrastructure.Entities.BugReports;
using Scope.Infrastructure.Entities.Checklist;
using Scope.Infrastructure.Entities.ExpLedger;
using Scope.Infrastructure.Entities.Goals;
using Scope.Infrastructure.Entities.GoldLedger;
using Scope.Infrastructure.Entities.Habits;
using Scope.Infrastructure.Entities.Inventory;
using Scope.Infrastructure.Entities.Journal;
using Scope.Infrastructure.Entities.KeyTransfer;
using Scope.Infrastructure.Entities.Monsters;
using Scope.Infrastructure.Entities.Projects;
using Scope.Infrastructure.Entities.SilverLedger;
using Scope.Infrastructure.Entities.Soldiers;
using Scope.Infrastructure.Entities.Tasks;
using Scope.Infrastructure.Entities.TimePeriods;
using Scope.Infrastructure.Entities.Users;
using Scope.Infrastructure.Entities.WhatsNew;

namespace Scope.Infrastructure.Mappings;

// Mappings between EF Core entities and domain models.
public class EntityMappingProfile : Profile
{
    public EntityMappingProfile()
    {
        CreateMap<TaskEntity, TaskModel>().ReverseMap();
        CreateMap<UserEntity, User>().ReverseMap();
        CreateMap<TimePeriodEntity, TimePeriod>().ReverseMap();
        CreateMap<HabitUnitEntity, HabitUnit>().ReverseMap();
        CreateMap<PremadeHabitEntity, PremadeHabit>().ReverseMap();
        CreateMap<HabitEntity, Habit>().ReverseMap();
        CreateMap<HabitIntervalEntity, HabitInterval>().ReverseMap();
        CreateMap<HabitCompletionLogEntity, HabitCompletionLog>().ReverseMap();
        CreateMap<HabitCompletionProjectionEntity, HabitCompletionProjection>().ReverseMap();

        // Soldier
        CreateMap<SoldierEntity, Soldier>().ReverseMap();

        // Achievements
        CreateMap<AchievementDefinitionEntity, AchievementDefinition>().ReverseMap();
        CreateMap<UserAchievementEntity, UserAchievement>().ReverseMap();

        // Journal
        CreateMap<JournalEntryEntity, JournalEntry>().ReverseMap();
        CreateMap<GuidedJournalQuestionSetEntity, GuidedJournalQuestionSet>().ReverseMap();

        // Goals
        CreateMap<GoalEntity, Goal>().ReverseMap();
        CreateMap<GoalHabitConnectorEntity, GoalHabitConnector>().ReverseMap();
        CreateMap<TaskGoalConnectorEntity, TaskGoalConnector>().ReverseMap();
        CreateMap<PremadeGoalEntity, PremadeGoal>().ReverseMap();
        CreateMap<PremadeTaskEntity, PremadeTask>().ReverseMap();
        CreateMap<PremadeGoalHabitConnectorEntity, PremadeGoalHabitConnector>().ReverseMap();
        CreateMap<InfocardEntity, Infocard>().ReverseMap();
        CreateMap<PremadeInfocardEntity, PremadeInfocard>().ReverseMap();
        CreateMap<PremadeGoalGuidedJournalEntity, PremadeGoalGuidedJournal>().ReverseMap();

        // Projects
        CreateMap<ProjectEntity, Project>().ReverseMap();

        // Key transfer
        CreateMap<KeyTransferSessionEntity, KeyTransferSession>().ReverseMap();

        // Bug reports
        CreateMap<BugReportEntity, BugReport>().ReverseMap();

        // What's new
        CreateMap<WhatsNewItemEntity, WhatsNewItem>().ReverseMap();

        // Ledger
        CreateMap<ExpLedgerEntryEntity, ExpLedgerEntry>().ReverseMap();
        CreateMap<GoldLedgerEntryEntity, GoldLedgerEntry>().ReverseMap();
        CreateMap<SilverLedgerEntryEntity, SilverLedgerEntry>().ReverseMap();

        // Checklist
        CreateMap<ChecklistItemEntity, ChecklistItem>().ReverseMap();

        // Inventory
        CreateMap<ItemInstanceEntity, ItemInstance>().ReverseMap();
        CreateMap<InventoryEntryEntity, InventoryEntry>().ReverseMap();
        CreateMap<EquippedItemEntity, EquippedItem>().ReverseMap();
        CreateMap<DailyShopItemEntity, DailyShopItem>().ReverseMap();
        CreateMap<WishlistItemEntity, WishlistItem>().ReverseMap();

        // Adventure board
        CreateMap<AdventureQuestEntity, AdventureQuest>().ReverseMap();

        // Arena
        CreateMap<ArenaFightEntity, ArenaFight>().ReverseMap();

        // Battle
        CreateMap<DungeonFightEntity, DungeonFight>().ReverseMap();

        // Monsters
        CreateMap<PremadeMonsterEntity, PremadeMonster>().ReverseMap();
        CreateMap<PremadeDungeonEntity, PremadeDungeon>().ReverseMap();
        CreateMap<PremadeDungeonEncounterEntity, PremadeDungeonEncounter>().ReverseMap();
        CreateMap<PremadeDungeonMonsterEntity, PremadeDungeonMonster>().ReverseMap();
        CreateMap<PremadeDungeonRequiredHabitEntity, PremadeDungeonRequiredHabit>().ReverseMap();

        // Adventure quest monsters
        CreateMap<AdventureQuestMonsterEntity, AdventureQuestMonster>().ReverseMap();
    }
}
