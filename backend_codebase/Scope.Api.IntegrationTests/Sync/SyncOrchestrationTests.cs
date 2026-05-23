using System.Net;
using System.Net.Http.Json;
using System.Text.Json;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using Scope.Api.DTO.Sync;
using Scope.Api.IntegrationTests.Builders;
using Scope.Api.IntegrationTests.Fixtures;
using Scope.Application.Repositories;
using Scope.Domain;
using Scope.Domain.Entities.Checklist;
using Scope.Domain.Entities.Habits;
using Scope.Infrastructure.Entities.AdventureBoard;
using Scope.Infrastructure.Entities.Arena;
using Scope.Infrastructure.Entities.Inventory;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Api.IntegrationTests.Sync;

// Handler orchestration: reset barrier, premade-habit dep augmentation, daily cleanup, checklist self-heal.
public sealed class SyncOrchestrationTests : IntegrationTestBase
{
    public SyncOrchestrationTests(PostgresFixture postgres)
        : base(postgres) { }

    private async Task<HttpResponseMessage> RawSyncAsync(
        HttpClient client,
        SyncChangesRequestDto request
    ) => await client.PostAsJsonAsync("/api/v1/sync", request, TestJson.Options);

    private async Task<SyncChangesResponseDto> SyncAsync(
        HttpClient client,
        SyncChangesRequestDto request
    )
    {
        var response = await RawSyncAsync(client, request);
        response
            .StatusCode.Should()
            .Be(HttpStatusCode.OK, "server logs:\n{0}", Factory.Logs.FormatErrorsAndWarnings());
        var body = await response.Content.ReadFromJsonAsync<SyncChangesResponseDto>(
            TestJson.Options
        );
        body.Should().NotBeNull();
        return body!;
    }

    // C1: reset barrier trips when client is behind, passes at equality (handler uses strict `<`).
    [Fact]
    public async Task C1_Reset_barrier_trips_below_but_passes_at_equal_timestamp()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);
        var resetAt = new DateTime(2026, 1, 1, 12, 0, 0, DateTimeKind.Utc);

        await QueryDbAsync(async db =>
        {
            var user = await db.Set<UserEntity>().FirstAsync(u => u.Id == TestUserId);
            user.ResetAt = resetAt;
            user.UpdatedAt = DateTime.UtcNow;
            await db.SaveChangesAsync();
            return 0;
        });

        using var client = CreateAuthenticatedClient();

        // Stale client (ClientResetAtUtc < ResetAt) → 409 RESET_REQUIRED.
        var stale = await RawSyncAsync(
            client,
            new SyncRequestBuilder().WithClientResetAtUtc(resetAt.AddSeconds(-1)).Build()
        );
        stale.StatusCode.Should().Be(HttpStatusCode.Conflict);
        using (var doc = JsonDocument.Parse(await stale.Content.ReadAsStringAsync()))
        {
            doc.RootElement.GetProperty("errorCode")
                .GetString()
                .Should()
                .Be(ErrorCodes.ResetRequired);
            doc.RootElement.GetProperty("serverResetAtUtc").GetDateTime().Should().Be(resetAt);
        }

        // Equal timestamp must pass the barrier (handler uses `<`, not `<=`).
        var equal = await RawSyncAsync(
            client,
            new SyncRequestBuilder().WithClientResetAtUtc(resetAt).Build()
        );
        equal.StatusCode.Should().Be(HttpStatusCode.OK);
    }

    // C3: daily rows (DailyShopItem, AdventureQuest, ArenaFight) older than 7 days are hard-deleted on every sync.
    [Fact]
    public async Task C3_Stale_daily_rows_are_hard_deleted_on_next_sync()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);
        // ArenaFight has an FK on OpponentId → Users - seed a real opponent.
        var opponentId = Guid.NewGuid().ToString();
        await UserSeeder.SeedAsync(Factory.Services, opponentId);
        var shopItem = DataBuilders.DailyShopItem(TestUserId);
        var quest = DataBuilders.AdventureQuest(TestUserId);
        var fight = DataBuilders.ArenaFight(TestUserId) with { OpponentId = opponentId };

        using var client = CreateAuthenticatedClient();
        await SyncAsync(
            client,
            new SyncRequestBuilder().With(shopItem).With(quest).With(fight).Build()
        );

        // Age all three rows past the 7-day cutoff.
        var staleDate = DateTime.UtcNow.AddDays(-10);
        await QueryDbAsync(async db =>
        {
            var s = await db.Set<DailyShopItemEntity>().FirstAsync(x => x.Id == shopItem.Id);
            s.UpdatedAt = staleDate;
            var q = await db.Set<AdventureQuestEntity>().FirstAsync(x => x.Id == quest.Id);
            q.UpdatedAt = staleDate;
            var f = await db.Set<ArenaFightEntity>().FirstAsync(x => x.Id == fight.Id);
            f.UpdatedAt = staleDate;
            await db.SaveChangesAsync();
            return 0;
        });

        // Any sync triggers the cleanup.
        await SyncAsync(client, new SyncRequestBuilder().Build());

        var (shopRows, questRows, fightRows) = await QueryDbAsync(async db =>
            (
                await db.Set<DailyShopItemEntity>().Where(x => x.Id == shopItem.Id).CountAsync(),
                await db.Set<AdventureQuestEntity>().Where(x => x.Id == quest.Id).CountAsync(),
                await db.Set<ArenaFightEntity>().Where(x => x.Id == fight.Id).CountAsync()
            )
        );
        shopRows.Should().Be(0);
        questRows.Should().Be(0);
        fightRows.Should().Be(0);
    }

    // C4: when all 16 ChecklistItemType rows are completed, the next sync flips User.HasCompletedChecklist.
    [Fact]
    public async Task C4_Self_heal_flips_HasCompletedChecklist_when_all_types_completed()
    {
        await UserSeeder.SeedAsync(
            Factory.Services,
            TestUserId,
            u => u.HasCompletedChecklist = false
        );

        // Seed all 16 ChecklistItemType rows via sync.
        var builder = new SyncRequestBuilder();
        foreach (var type in Enum.GetValues<ChecklistItemType>())
        {
            builder.With(DataBuilders.ChecklistItem(TestUserId, type, isCompleted: true));
        }

        using var client = CreateAuthenticatedClient();
        await SyncAsync(client, builder.Build());

        // Next sync should trigger self-heal (items are now committed).
        var response = await SyncAsync(client, new SyncRequestBuilder().Build());
        response
            .SyncedUsers.Should()
            .ContainSingle(u => u.Id == TestUserId && u.HasCompletedChecklist);

        var stored = await QueryDbAsync(db =>
            db.Set<UserEntity>().FirstAsync(u => u.Id == TestUserId)
        );
        stored.HasCompletedChecklist.Should().BeTrue();
    }

    // C2: a synced habit referencing a custom premade habit pulls that habit plus its non-global Unit + Interval.
    [Fact]
    public async Task C2_Referenced_custom_premade_habit_and_its_non_global_deps_are_augmented()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);

        // Seed a custom PremadeHabit directly (clients can't publish via sync). Its template Unit
        // is non-global so the augmenter must include it.
        var templateUnitId = Guid.NewGuid().ToString();
        var templateIntervalId = Guid.NewGuid().ToString();
        var premadeHabitId = Guid.NewGuid().ToString();

        using (var scope = CreateScope())
        {
            var uow = scope.ServiceProvider.GetRequiredService<IUnitOfWork>();
            await uow.HabitUnits.AddAsync(
                new HabitUnit
                {
                    Id = templateUnitId,
                    UserId = null,
                    Name = "Template unit",
                    UnitType = UnitType.Time,
                    IsGlobal = false,
                    IsArchived = false,
                    IsTemplate = true,
                    IsClonedFromPremade = false,
                    CreatedAt = TestClock.BaseUtc,
                    UpdatedAt = TestClock.BaseUtc,
                    IsDeleted = false,
                }
            );
            await uow.HabitIntervals.AddAsync(
                new HabitInterval
                {
                    Id = templateIntervalId,
                    UserId = null,
                    HabitId = null,
                    GoalIntervalType = GoalIntervalType.PerDay,
                    ShowHabitIntervalType = ShowHabitIntervalType.Daily,
                    ShowHabitOnDays = "1111111",
                    StartDate = TestClock.BaseUtc,
                    CompletionGoal = 1,
                    IsGlobal = false,
                    HabitUnitId = templateUnitId,
                    GoalUnitId = templateUnitId,
                    IsTemplate = true,
                    CreatedAt = TestClock.BaseUtc,
                    UpdatedAt = TestClock.BaseUtc,
                    IsDeleted = false,
                }
            );
            await uow.PremadeHabits.AddAsync(
                new PremadeHabit
                {
                    Id = premadeHabitId,
                    Name = "Custom premade",
                    Description = "",
                    IsBadHabit = false,
                    AcceptedUnitType = UnitType.Time,
                    UnitId = templateUnitId,
                    IntervalId = templateIntervalId,
                    CategoryType = HabitCategoryType.Health,
                    IconCode = "icon",
                    NumberOfUsers = 1,
                    IsArchived = false,
                    IsGoalExclusive = false,
                    AuthorId = TestUserId,
                    CreatedAt = TestClock.BaseUtc,
                    UpdatedAt = TestClock.BaseUtc,
                    IsDeleted = false,
                }
            );
            await uow.CompleteAsync();
        }

        // The habit the client uploads references the custom PremadeHabit
        // but carries its own user-owned Unit (not the template).
        var userUnit = DataBuilders.HabitUnit(TestUserId);
        var habit = DataBuilders.Habit(TestUserId, userUnit.Id) with
        {
            PremadeHabitId = premadeHabitId,
        };

        using var client = CreateAuthenticatedClient();
        var response = await SyncAsync(
            client,
            new SyncRequestBuilder().With(userUnit).With(habit).Build()
        );

        response.SyncedPremadeHabits.Should().ContainSingle(p => p.Id == premadeHabitId);
        response
            .SyncedHabitUnits.Should()
            .Contain(u => u.Id == templateUnitId, "non-global template unit must be augmented");
        response.SyncedHabitIntervals.Should().Contain(i => i.Id == templateIntervalId);
    }
}
