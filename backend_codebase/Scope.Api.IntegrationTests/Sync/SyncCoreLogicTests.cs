using System.Net;
using System.Net.Http.Json;
using Microsoft.EntityFrameworkCore;
using Scope.Api.DTO.Sync;
using Scope.Api.IntegrationTests.Builders;
using Scope.Api.IntegrationTests.Fixtures;
using Scope.Domain.Entities.Tasks;
using Scope.Infrastructure.Entities.Tasks;

namespace Scope.Api.IntegrationTests.Sync;

// Conflict-resolver paths and cursor math.
public sealed class SyncCoreLogicTests : IntegrationTestBase
{
    public SyncCoreLogicTests(PostgresFixture postgres)
        : base(postgres) { }

    private async Task<SyncChangesResponseDto> PostSyncAsync(
        HttpClient client,
        SyncChangesRequestDto request
    )
    {
        var response = await client.PostAsJsonAsync("/api/v1/sync", request, TestJson.Options);
        response
            .StatusCode.Should()
            .Be(HttpStatusCode.OK, "server logs:\n{0}", Factory.Logs.FormatErrorsAndWarnings());
        var body = await response.Content.ReadFromJsonAsync<SyncChangesResponseDto>(
            TestJson.Options
        );
        body.Should().NotBeNull();
        return body!;
    }

    // B1: non-default fields survive the Data ↔ Entity AutoMapper round trip and JSON on both sides.
    [Fact]
    public async Task B1_Round_trip_preserves_non_default_task_fields()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);
        var timePeriod = DataBuilders.TimePeriod();
        var task = DataBuilders.Task(TestUserId, timePeriod.Id) with
        {
            Name = "Buy milk",
            Description = "2% at the corner store",
            Priority = TaskPriorityType.High,
            Difficulty = 3,
            SortOrder = 42,
        };

        using var client = CreateAuthenticatedClient();
        var response = await PostSyncAsync(
            client,
            new SyncRequestBuilder().With(timePeriod).With(task).Build()
        );

        var echoed = response.SyncedTasks.SingleOrDefault(t => t.Id == task.Id);
        echoed.Should().NotBeNull();
        echoed!.Name.Should().Be("Buy milk");
        echoed.Description.Should().Be("2% at the corner store");
        echoed.Priority.Should().Be(TaskPriorityType.High);
        echoed.Difficulty.Should().Be(3);
        echoed.SortOrder.Should().Be(42);
        echoed.IsCompleted.Should().BeFalse();
        echoed.IsDeleted.Should().BeFalse();

        var persisted = await QueryDbAsync(db =>
            db.Set<TaskEntity>().FirstAsync(x => x.Id == task.Id)
        );
        persisted.Name.Should().Be("Buy milk");
        persisted.Priority.Should().Be(TaskPriorityType.High);
        persisted.Difficulty.Should().Be(3);
    }

    // B2: last-write-wins. A newer UpdatedAt on the request overrides the server row.
    [Fact]
    public async Task B2_Request_newer_than_server_wins_on_conflict()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);
        var timePeriod = DataBuilders.TimePeriod();

        // First sync - seeds the server row.
        var earlier = DataBuilders.Task(
            TestUserId,
            timePeriod.Id,
            updatedAt: TestClock.AtSecond(0)
        ) with
        {
            Name = "Original",
        };
        using var client = CreateAuthenticatedClient();
        await PostSyncAsync(
            client,
            new SyncRequestBuilder().With(timePeriod).With(earlier).Build()
        );

        // Second sync - same Id, newer UpdatedAt, different Name.
        var newer = earlier with
        {
            Name = "Updated",
            UpdatedAt = TestClock.AtSecond(60),
        };
        await PostSyncAsync(client, new SyncRequestBuilder().With(newer).Build());

        var persisted = await QueryDbAsync(db =>
            db.Set<TaskEntity>().FirstAsync(x => x.Id == earlier.Id)
        );
        persisted.Name.Should().Be("Updated");
    }

    // B3: a stale client edit cannot resurrect a server-deleted row.
    [Fact]
    public async Task B3_Stale_client_edit_cannot_resurrect_server_deleted_row()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);
        var timePeriod = DataBuilders.TimePeriod();
        using var client = CreateAuthenticatedClient();

        var task = DataBuilders.Task(TestUserId, timePeriod.Id, updatedAt: TestClock.AtSecond(0));
        await PostSyncAsync(client, new SyncRequestBuilder().With(timePeriod).With(task).Build());

        // Server-side deletion at a later timestamp.
        var serverDelete = task with
        {
            IsDeleted = true,
            UpdatedAt = TestClock.AtSecond(60),
        };
        await PostSyncAsync(client, new SyncRequestBuilder().With(serverDelete).Build());

        // Stale client edit - older UpdatedAt, flips IsDeleted back.
        var staleEdit = task with
        {
            IsDeleted = false,
            UpdatedAt = TestClock.AtSecond(30),
            Name = "Resurrected",
        };
        var response = await PostSyncAsync(
            client,
            new SyncRequestBuilder().With(staleEdit).Build()
        );

        var persisted = await QueryDbAsync(db =>
            db.Set<TaskEntity>().FirstAsync(x => x.Id == task.Id)
        );
        persisted.IsDeleted.Should().BeTrue();
        persisted.Name.Should().NotBe("Resurrected");

        // Response echoes the server's deleted row so client can catch up.
        response
            .SyncedTasks.Should()
            .Contain(t => t.Id == task.Id && t.IsDeleted && t.UpdatedAt == TestClock.AtSecond(60));
    }

    // B4: a first sync with an epoch cursor pulls all existing server rows.
    [Fact]
    public async Task B4_First_sync_with_epoch_cursor_returns_all_existing_rows()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);
        var timePeriod = DataBuilders.TimePeriod();
        var task = DataBuilders.Task(TestUserId, timePeriod.Id);
        var unit = DataBuilders.HabitUnit(TestUserId);
        var habit = DataBuilders.Habit(TestUserId, unit.Id);

        using var client = CreateAuthenticatedClient();
        await PostSyncAsync(
            client,
            new SyncRequestBuilder().With(timePeriod).With(task).With(unit).With(habit).Build()
        );

        // Now simulate a new device / full resync: empty request, epoch cursor.
        var pullResponse = await PostSyncAsync(
            client,
            new SyncRequestBuilder().WithLastSyncTime(DateTime.MinValue).Build()
        );

        pullResponse.SyncedTasks.Should().ContainSingle(t => t.Id == task.Id);
        pullResponse.SyncedHabits.Should().ContainSingle(h => h.Id == habit.Id);
        pullResponse.SyncedHabitUnits.Should().ContainSingle(u => u.Id == unit.Id);
        pullResponse.SyncedTimePeriods.Should().ContainSingle(tp => tp.Id == timePeriod.Id);
    }

    // B5: cursor round trip is lossless and non-duplicating.
    [Fact]
    public async Task B5_Cursor_round_trip_is_lossless_and_non_duplicating()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);
        var timePeriod = DataBuilders.TimePeriod();
        var task = DataBuilders.Task(TestUserId, timePeriod.Id);

        using var client = CreateAuthenticatedClient();
        var first = await PostSyncAsync(
            client,
            new SyncRequestBuilder().With(timePeriod).With(task).Build()
        );

        // Second sync uses the watermark from the first as its cursor and
        // carries nothing new.
        var second = await PostSyncAsync(
            client,
            new SyncRequestBuilder().WithLastSyncTime(first.SyncPerformedAtUtc).Build()
        );

        // The task's UpdatedAt (TestClock.BaseUtc) is before the first sync's
        // SyncPerformedAt minus the 10-min margin, so it should NOT come back
        // on the second sync. Anything returned would mean duplicate pull.
        second.SyncedTasks.Should().BeEmpty();
        second.SyncedTimePeriods.Should().BeEmpty();

        // And the row is still in DB - no side effect of the second sync.
        var dbCount = await QueryDbAsync(db =>
            db.Set<TaskEntity>().Where(x => x.Id == task.Id).CountAsync()
        );
        dbCount.Should().Be(1);
    }

    // B6: a born-deleted row is echoed back but no tombstone is persisted.
    [Fact]
    public async Task B6_Born_deleted_row_is_echoed_but_not_persisted()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);
        var timePeriod = DataBuilders.TimePeriod();
        var bornDeleted = DataBuilders.Task(TestUserId, timePeriod.Id) with { IsDeleted = true };

        using var client = CreateAuthenticatedClient();
        var response = await PostSyncAsync(
            client,
            new SyncRequestBuilder().With(timePeriod).With(bornDeleted).Build()
        );

        response.SyncedTasks.Should().ContainSingle(t => t.Id == bornDeleted.Id && t.IsDeleted);

        var dbCount = await QueryDbAsync(db =>
            db.Set<TaskEntity>().Where(x => x.Id == bornDeleted.Id).CountAsync()
        );
        dbCount.Should().Be(0, "no tombstone row should be persisted for a born-deleted entity");
    }

    // B7: delete wins even when the request has a newer timestamp.
    [Fact]
    public async Task B7_Delete_wins_even_when_request_has_newer_timestamp()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);
        var timePeriod = DataBuilders.TimePeriod();
        using var client = CreateAuthenticatedClient();

        // Seed the row as deleted (via a prior sync carrying the deletion).
        var task = DataBuilders.Task(TestUserId, timePeriod.Id, updatedAt: TestClock.AtSecond(0));
        await PostSyncAsync(client, new SyncRequestBuilder().With(timePeriod).With(task).Build());

        var serverDeleted = task with { IsDeleted = true, UpdatedAt = TestClock.AtSecond(60) };
        await PostSyncAsync(client, new SyncRequestBuilder().With(serverDeleted).Build());

        // Request is newer than the server's deletion but tries to undelete.
        var newerUndelete = task with
        {
            IsDeleted = false,
            UpdatedAt = TestClock.AtSecond(120),
            Name = "Should not land",
        };
        var response = await PostSyncAsync(
            client,
            new SyncRequestBuilder().With(newerUndelete).Build()
        );

        var persisted = await QueryDbAsync(db =>
            db.Set<TaskEntity>().FirstAsync(x => x.Id == task.Id)
        );
        persisted.IsDeleted.Should().BeTrue();
        persisted.Name.Should().NotBe("Should not land");
        response.SyncedTasks.Should().Contain(t => t.Id == task.Id && t.IsDeleted);
    }

    // B8: server-side edits from another device flow down on the next sync.
    [Fact]
    public async Task B8_Server_side_updates_are_pushed_to_clients_on_next_sync()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);
        var timePeriod = DataBuilders.TimePeriod();
        var task = DataBuilders.Task(TestUserId, timePeriod.Id, updatedAt: TestClock.AtSecond(0));

        using var client = CreateAuthenticatedClient();
        var first = await PostSyncAsync(
            client,
            new SyncRequestBuilder().With(timePeriod).With(task).Build()
        );

        // Another device writes directly to the DB - bump UpdatedAt well past
        // the cursor margin so the next pull definitely picks it up.
        await QueryDbAsync(async db =>
        {
            var row = await db.Set<TaskEntity>().FirstAsync(x => x.Id == task.Id);
            row.Name = "Edited on other device";
            row.UpdatedAt = DateTime.UtcNow.AddHours(1);
            await db.SaveChangesAsync();
            return 0;
        });

        var second = await PostSyncAsync(
            client,
            new SyncRequestBuilder().WithLastSyncTime(first.SyncPerformedAtUtc).Build()
        );

        second
            .SyncedTasks.Should()
            .ContainSingle(t => t.Id == task.Id && t.Name == "Edited on other device");
    }
}
