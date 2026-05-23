using Asp.Versioning;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Scope.Api.DTO.Sync;
using Scope.Application.DataContracts;
using Scope.Application.Handlers.SyncChanges;
using Scope.Application.Services;
using Scope.Domain;

namespace Scope.Api.Controllers.Synchronization;

// Sync endpoint. Stamps the request's Data lists with the authenticated
// user id, forwards them, then maps the result back to the response DTO.
[ApiController]
[Authorize]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}/sync")]
public class SyncController(IMediator mediator, ICurrentUserService currentUserService)
    : ControllerBase
{
    [HttpPost]
    [ProducesResponseType(typeof(SyncChangesResponseDto), 200)]
    public async Task<ActionResult<SyncChangesResponseDto>> SyncChanges(
        [FromBody] SyncChangesRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;

        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized("User ID not found");
        }

        var command = new SyncChangesCommand
        {
            LastSyncTime = requestDto.LastSyncTime,
            ClientResetAtUtc = requestDto.ClientResetAtUtc,

            TasksForSync = requestDto
                .TasksForSync.Select(data => data with { UserId = userId })
                .ToList(),

            // Time periods are global (no UserId)
            TimePeriodsForSync = requestDto.TimePeriodsForSync,

            HabitUnitsForSync = requestDto
                .HabitUnitsForSync.Select(data =>
                    data with
                    {
                        // Global/template rows keep null UserId so they survive a reset.
                        // User-owned rows are stamped from auth; client values aren't trusted.
                        UserId = data.IsGlobal || data.IsTemplate ? null : userId,
                    }
                )
                .ToList(),

            HabitsForSync = requestDto
                .HabitsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            HabitIntervalsForSync = requestDto
                .HabitIntervalsForSync.Select(data =>
                    data with
                    {
                        // Template/global intervals stay null (premade habits
                        // FK to them, a reset would break it). User-owned rows
                        // are stamped from auth.
                        UserId = data.IsGlobal || data.IsTemplate ? null : userId,
                    }
                )
                .ToList(),

            HabitCompletionLogsForSync = requestDto
                .HabitCompletionLogsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            HabitCompletionProjectionsForSync = requestDto.HabitCompletionProjectionsForSync,

            SoldiersForSync = requestDto
                .SoldiersForSync.Select(data => data with { UserId = userId })
                .ToList(),

            JournalEntriesForSync = requestDto
                .JournalEntriesForSync.Select(data => data with { UserId = userId })
                .ToList(),

            GoalsForSync = requestDto
                .GoalsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            GoalHabitConnectorsForSync = requestDto
                .GoalHabitConnectorsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            TaskGoalConnectorsForSync = requestDto
                .TaskGoalConnectorsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            // Premade entities are receive-only (empty lists from client)
            PremadeGoalsForSync = new List<PremadeGoalData>(),
            PremadeTasksForSync = new List<PremadeTaskData>(),
            PremadeGoalHabitConnectorsForSync = new List<PremadeGoalHabitConnectorData>(),

            ProjectsForSync = requestDto
                .ProjectsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            UserAchievementsForSync = requestDto
                .UserAchievementsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            ChecklistItemsForSync = requestDto
                .ChecklistItemsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            ItemInstancesForSync = requestDto
                .ItemInstancesForSync.Select(data => data with { UserId = userId })
                .ToList(),

            InventoryEntriesForSync = requestDto
                .InventoryEntriesForSync.Select(data => data with { UserId = userId })
                .ToList(),

            EquippedItemsForSync = requestDto
                .EquippedItemsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            DailyShopItemsForSync = requestDto
                .DailyShopItemsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            WishlistItemsForSync = requestDto
                .WishlistItemsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            AdventureQuestsForSync = requestDto
                .AdventureQuestsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            ArenaFightsForSync = requestDto
                .ArenaFightsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            // Infocard entities (user-owned, bidirectional)
            InfocardsForSync = requestDto
                .InfocardsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            // Dungeon fight entities (user-owned, bidirectional)
            DungeonFightsForSync = requestDto
                .DungeonFightsForSync.Select(data => data with { UserId = userId })
                .ToList(),

            // Adventure quest monsters (user-owned, bidirectional)
            AdventureQuestMonstersForSync = requestDto
                .AdventureQuestMonstersForSync.Select(data => data with { UserId = userId })
                .ToList(),

            // Premade monster entities are receive-only (empty lists from client)
            PremadeMonstersForSync = new List<PremadeMonsterData>(),
            PremadeDungeonsForSync = new List<PremadeDungeonData>(),
            PremadeDungeonEncountersForSync = new List<PremadeDungeonEncounterData>(),
            PremadeDungeonMonstersForSync = new List<PremadeDungeonMonsterData>(),
        };

        var result = await mediator.Send(command);

        // Client is behind the server's ResetAt. Return 409 with the server
        // timestamp so the client can adopt it before retrying.
        if (result is SyncChangesResetRequiredResult resetResult)
        {
            return StatusCode(
                StatusCodes.Status409Conflict,
                new
                {
                    statusCode = StatusCodes.Status409Conflict,
                    errorCode = ErrorCodes.ResetRequired,
                    message = "Account was reset, client must wipe local state and resync",
                    serverResetAtUtc = resetResult.ServerResetAtUtc,
                }
            );
        }

        var succeeded = (SyncChangesSucceededResult)result;

        var response = new SyncChangesResponseDto
        {
            SyncedTimePeriods = succeeded.UpdatedTimePeriods,
            SyncedTasks = succeeded.UpdatedTasks,
            SyncedHabitUnits = succeeded.UpdatedHabitUnits,
            SyncedPremadeHabits = succeeded.UpdatedPremadeHabits,
            SyncedHabitIntervals = succeeded.UpdatedHabitIntervals,
            SyncedHabits = succeeded.UpdatedHabits,
            SyncedHabitCompletionLogs = succeeded.UpdatedHabitCompletionLogs,
            SyncedHabitCompletionProjections = succeeded.UpdatedHabitCompletionProjections,
            SyncedUsers = succeeded.SyncedUsers,
            SyncedSoldiers = succeeded.UpdatedSoldiers,
            SyncedJournalEntries = succeeded.UpdatedJournalEntries,
            SyncedGoals = succeeded.UpdatedGoals,
            SyncedGoalHabitConnectors = succeeded.UpdatedGoalHabitConnectors,
            SyncedTaskGoalConnectors = succeeded.UpdatedTaskGoalConnectors,
            SyncedPremadeGoals = succeeded.UpdatedPremadeGoals,
            SyncedPremadeTasks = succeeded.UpdatedPremadeTasks,
            SyncedPremadeGoalHabitConnectors = succeeded.UpdatedPremadeGoalHabitConnectors,
            SyncedProjects = succeeded.UpdatedProjects,
            SyncedUserAchievements = succeeded.UpdatedUserAchievements,
            SyncedChecklistItems = succeeded.UpdatedChecklistItems,
            SyncedItemInstances = succeeded.UpdatedItemInstances,
            SyncedInventoryEntries = succeeded.UpdatedInventoryEntries,
            SyncedEquippedItems = succeeded.UpdatedEquippedItems,
            SyncedDailyShopItems = succeeded.UpdatedDailyShopItems,
            SyncedWishlistItems = succeeded.UpdatedWishlistItems,
            SyncedAdventureQuests = succeeded.UpdatedAdventureQuests,
            SyncedAdventureQuestMonsters = succeeded.UpdatedAdventureQuestMonsters,
            SyncedArenaFights = succeeded.UpdatedArenaFights,
            SyncedPremadeMonsters = succeeded.UpdatedPremadeMonsters,
            SyncedPremadeDungeons = succeeded.UpdatedPremadeDungeons,
            SyncedPremadeDungeonEncounters = succeeded.UpdatedPremadeDungeonEncounters,
            SyncedPremadeDungeonMonsters = succeeded.UpdatedPremadeDungeonMonsters,
            SyncedPremadeDungeonRequiredHabits = succeeded.UpdatedPremadeDungeonRequiredHabits,
            SyncedInfocards = succeeded.UpdatedInfocards,
            SyncedDungeonFights = succeeded.UpdatedDungeonFights,
            SyncedPremadeInfocards = succeeded.UpdatedPremadeInfocards,
            SyncedGuidedJournalQuestionSets = succeeded.UpdatedGuidedJournalQuestionSets,
            SyncedPremadeGoalGuidedJournals = succeeded.UpdatedPremadeGoalGuidedJournals,
            SyncPerformedAtUtc = succeeded.SyncPerformedAt,
            ServerResetAtUtc = succeeded.ServerResetAt,
        };

        return Ok(response);
    }
}
