using System.Net;
using System.Net.Http.Json;
using Microsoft.EntityFrameworkCore;
using Scope.Api.IntegrationTests.Builders;
using Scope.Api.IntegrationTests.Fixtures;
using Scope.Infrastructure.Entities.Inventory;
using Scope.Infrastructure.Entities.Tasks;
using Scope.Infrastructure.Entities.TimePeriods;

namespace Scope.Api.IntegrationTests.Sync;

// Transactional guarantees and post-commit side effects.
public sealed class SyncSideEffectsTests : IntegrationTestBase
{
    public SyncSideEffectsTests(PostgresFixture postgres)
        : base(postgres) { }

    // D1: an FK violation on one entity rolls back every other write in the same sync.
    [Fact]
    public async Task D1_FK_violation_rolls_back_entire_sync_transaction()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);

        var timePeriod = DataBuilders.TimePeriod();
        var task = DataBuilders.Task(TestUserId, timePeriod.Id);
        var orphanHabit = DataBuilders.Habit(TestUserId, unitId: Guid.NewGuid().ToString());

        using var client = CreateAuthenticatedClient();
        var response = await client.PostAsJsonAsync(
            "/api/v1/sync",
            new SyncRequestBuilder().With(timePeriod).With(task).With(orphanHabit).Build(),
            TestJson.Options
        );

        response.IsSuccessStatusCode.Should().BeFalse();

        var (taskRows, timePeriodRows) = await QueryDbAsync(async db =>
            (
                await db.Set<TaskEntity>().Where(t => t.Id == task.Id).CountAsync(),
                await db.Set<TimePeriodEntity>().Where(tp => tp.Id == timePeriod.Id).CountAsync()
            )
        );
        taskRows
            .Should()
            .Be(0, "a FK violation on one entity must roll back all other writes in the same sync");
        timePeriodRows.Should().Be(0);
    }

    // D2: soft-deleting a wishlist item with an image triggers the GCS purge with the correct object path.
    [Fact]
    public async Task D2_Soft_deleted_wishlist_item_with_image_triggers_GCS_purge()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);
        const string filename = "photo.jpg";
        var wishlist = DataBuilders.WishlistItem(
            TestUserId,
            imageFilename: filename,
            updatedAt: TestClock.AtSecond(0)
        );

        using var client = CreateAuthenticatedClient();
        // Seed first.
        await client.PostAsJsonAsync(
            "/api/v1/sync",
            new SyncRequestBuilder().With(wishlist).Build(),
            TestJson.Options
        );

        Factory.Gcs.DeletedPaths.Clear();

        // Soft-delete via a second sync.
        var deleted = wishlist with
        {
            IsDeleted = true,
            UpdatedAt = TestClock.AtSecond(60),
        };
        var deleteResponse = await client.PostAsJsonAsync(
            "/api/v1/sync",
            new SyncRequestBuilder().With(deleted).Build(),
            TestJson.Options
        );
        deleteResponse.StatusCode.Should().Be(HttpStatusCode.OK);

        Factory.Gcs.DeletedPaths.Should().Contain($"users/{TestUserId}/wishlistItems/{filename}");

        // And the soft-delete must be committed regardless of GCS.
        var persisted = await QueryDbAsync(db =>
            db.Set<WishlistItemEntity>().FirstAsync(w => w.Id == wishlist.Id)
        );
        persisted.IsDeleted.Should().BeTrue();
    }

    // D3: GCS purge failure is logged and swallowed; sync still returns 200 because the DB write already landed.
    [Fact]
    public async Task D3_GCS_purge_failure_does_not_fail_the_sync()
    {
        await UserSeeder.SeedAsync(Factory.Services, TestUserId);
        var wishlist = DataBuilders.WishlistItem(
            TestUserId,
            imageFilename: "photo.jpg",
            updatedAt: TestClock.AtSecond(0)
        );

        using var client = CreateAuthenticatedClient();
        await client.PostAsJsonAsync(
            "/api/v1/sync",
            new SyncRequestBuilder().With(wishlist).Build(),
            TestJson.Options
        );

        // Arm the fake GCS to throw on any subsequent delete.
        Factory.Gcs.ThrowOnDelete = true;

        var deleted = wishlist with { IsDeleted = true, UpdatedAt = TestClock.AtSecond(60) };
        var response = await client.PostAsJsonAsync(
            "/api/v1/sync",
            new SyncRequestBuilder().With(deleted).Build(),
            TestJson.Options
        );

        response
            .StatusCode.Should()
            .Be(HttpStatusCode.OK, "GCS is best-effort - failures must not break sync");

        // DB still reflects the soft-delete.
        var persisted = await QueryDbAsync(db =>
            db.Set<WishlistItemEntity>().FirstAsync(w => w.Id == wishlist.Id)
        );
        persisted.IsDeleted.Should().BeTrue();

        // Warning was logged for the swallowed error.
        Factory
            .Logs.Snapshot()
            .Should()
            .Contain(e =>
                e.Category.Contains("SyncChanges")
                && e.Message.Contains("Failed to delete orphaned wishlist image")
            );
    }
}
