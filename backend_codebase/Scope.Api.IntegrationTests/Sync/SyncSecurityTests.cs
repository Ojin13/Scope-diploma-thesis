using System.Net;
using System.Net.Http.Json;
using System.Text.Json;
using Microsoft.EntityFrameworkCore;
using Scope.Api.DTO.Sync;
using Scope.Api.IntegrationTests.Builders;
using Scope.Api.IntegrationTests.Fixtures;
using Scope.Domain;
using Scope.Infrastructure.Entities.Goals;
using Scope.Infrastructure.Entities.Habits;
using Scope.Infrastructure.Entities.Tasks;

namespace Scope.Api.IntegrationTests.Sync;

// Sync endpoint security: data isolation, anti-spoofing, auth.
public sealed class SyncSecurityTests : IntegrationTestBase
{
    public SyncSecurityTests(PostgresFixture postgres)
        : base(postgres) { }

    // A1: one user's sync never returns another user's rows, even on a full pull.
    [Fact]
    public async Task A1_User_sync_never_returns_another_users_rows()
    {
        var userA = TestUserId;
        var userB = Guid.NewGuid().ToString();
        await UserSeeder.SeedAsync(Factory.Services, userA);
        await UserSeeder.SeedAsync(Factory.Services, userB);

        // UserB populates their own data via a normal sync.
        var timePeriod = DataBuilders.TimePeriod();
        var unit = DataBuilders.HabitUnit(userB);
        var userBTask = DataBuilders.Task(userB, timePeriod.Id);
        var userBHabit = DataBuilders.Habit(userB, unit.Id);
        var userBGoal = DataBuilders.Goal(userB, timePeriod.Id);

        var userBRequest = new SyncRequestBuilder()
            .With(timePeriod)
            .With(unit)
            .With(userBTask)
            .With(userBHabit)
            .With(userBGoal)
            .Build();

        using var userBClient = CreateAuthenticatedClient(userB);
        var userBResponse = await userBClient.PostAsJsonAsync("/api/v1/sync", userBRequest);
        userBResponse.StatusCode.Should().Be(HttpStatusCode.OK);

        // UserA does a full pull; response must contain no UserB rows.
        using var userAClient = CreateAuthenticatedClient(userA);
        var userARequest = new SyncRequestBuilder().WithLastSyncTime(DateTime.MinValue).Build();
        var userAResponse = await userAClient.PostAsJsonAsync("/api/v1/sync", userARequest);
        userAResponse.StatusCode.Should().Be(HttpStatusCode.OK);

        var body = await userAResponse.Content.ReadFromJsonAsync<SyncChangesResponseDto>(
            TestJson.Options
        );
        body.Should().NotBeNull();

        body!.SyncedTasks.Should().NotContain(t => t.Id == userBTask.Id);
        body.SyncedHabits.Should().NotContain(h => h.Id == userBHabit.Id);
        body.SyncedHabitUnits.Should().NotContain(u => u.Id == unit.Id);
        body.SyncedGoals.Should().NotContain(g => g.Id == userBGoal.Id);
    }

    // A3: spoofed UserId in entity payloads is overridden by the controller before the handler sees it.
    [Fact]
    public async Task A3_Spoofed_UserId_in_entity_payload_is_overridden_by_controller()
    {
        var attacker = TestUserId;
        var victim = Guid.NewGuid().ToString();
        await UserSeeder.SeedAsync(Factory.Services, attacker);
        await UserSeeder.SeedAsync(Factory.Services, victim);

        var timePeriod = DataBuilders.TimePeriod();
        var unit = DataBuilders.HabitUnit(attacker);
        var task = DataBuilders.Task(attacker, timePeriod.Id) with { UserId = victim };
        var habit = DataBuilders.Habit(attacker, unit.Id) with { UserId = victim };
        var goal = DataBuilders.Goal(attacker, timePeriod.Id) with { UserId = victim };

        var request = new SyncRequestBuilder()
            .With(timePeriod)
            .With(unit)
            .With(task)
            .With(habit)
            .With(goal)
            .Build();

        using var client = CreateAuthenticatedClient(attacker);
        var response = await client.PostAsJsonAsync("/api/v1/sync", request);
        response.StatusCode.Should().Be(HttpStatusCode.OK);

        var (taskUserId, habitUserId, goalUserId) = await QueryDbAsync(async db =>
        {
            var t = await db.Set<TaskEntity>().FirstAsync(x => x.Id == task.Id);
            var h = await db.Set<HabitEntity>().FirstAsync(x => x.Id == habit.Id);
            var g = await db.Set<GoalEntity>().FirstAsync(x => x.Id == goal.Id);
            return (t.UserId, h.UserId, g.UserId);
        });

        taskUserId.Should().Be(attacker, "controller must ignore client-supplied UserId");
        habitUserId.Should().Be(attacker);
        goalUserId.Should().Be(attacker);
    }

    // A4: sync for a missing user returns 409 ACCOUNT_DELETED (defence-in-depth; HMAC normally catches it first).
    [Fact]
    public async Task A4_Sync_for_missing_user_returns_409_ACCOUNT_DELETED()
    {
        // Intentionally not seeding a User row for TestUserId.
        var request = new SyncRequestBuilder().Build();

        using var client = CreateAuthenticatedClient();
        var response = await client.PostAsJsonAsync("/api/v1/sync", request);

        response.StatusCode.Should().Be(HttpStatusCode.Conflict);

        using var bodyStream = await response.Content.ReadAsStreamAsync();
        using var doc = await JsonDocument.ParseAsync(bodyStream);
        doc.RootElement.GetProperty("errorCode").GetString().Should().Be(ErrorCodes.AccountDeleted);
    }

    // A5d: spoofed UserId on a user-owned HabitUnit is overridden. Regression for the old `data.UserId ?? userId` path.
    [Fact]
    public async Task A5d_User_owned_HabitUnit_with_spoofed_UserId_is_overridden()
    {
        var attacker = TestUserId;
        var victim = Guid.NewGuid().ToString();
        await UserSeeder.SeedAsync(Factory.Services, attacker);
        await UserSeeder.SeedAsync(Factory.Services, victim);

        var unit = DataBuilders.HabitUnit(attacker) with { UserId = victim };
        var request = new SyncRequestBuilder().With(unit).Build();

        using var client = CreateAuthenticatedClient(attacker);
        var response = await client.PostAsJsonAsync("/api/v1/sync", request);
        response.StatusCode.Should().Be(HttpStatusCode.OK);

        var stored = await QueryDbAsync(db =>
            db.Set<HabitUnitEntity>().FirstAsync(x => x.Id == unit.Id)
        );
        stored.UserId.Should().Be(attacker, "spoofed UserId must be overridden with auth'd user");
    }
}
