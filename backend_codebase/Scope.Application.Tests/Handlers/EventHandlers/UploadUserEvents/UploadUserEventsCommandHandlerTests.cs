using System.Text.Json;
using Scope.Application.Handlers.UploadUserEvents;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Events;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.EventHandlers.UploadUserEvents;

public class UploadUserEventsCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldRouteGrantRewardEvents_ToProcessHandler()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);

        var user = new UserBuilder().WithId("user-1").WithGoldAmount(50).Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        var eventData = JsonSerializer.Serialize(
            new
            {
                goldAmount = 5,
                expAmount = 10,
                reason = "habitCompletion",
                occurredAt = DateTime.UtcNow,
            },
            new JsonSerializerOptions { PropertyNamingPolicy = JsonNamingPolicy.CamelCase }
        );

        // Act
        var result = await Mediator.Send(
            new UploadUserEventsCommand
            {
                UserId = "user-1",
                Events =
                [
                    new UserEventData
                    {
                        Id = "evt-1",
                        EventType = UserEventType.GrantReward,
                        EventData = eventData,
                        CreatedAt = DateTime.UtcNow,
                    },
                ],
            }
        );

        // Assert - event was processed and confirmed
        result.ConfirmedIds.Should().Contain("evt-1");
    }

    [Fact]
    public async Task ShouldRoutePremadeHabitEvents_ToStatsHandler()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);

        var user = new UserBuilder().WithId("user-1").Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        var habit = new PremadeHabitBuilder().WithId("habit-1").WithNumberOfUsers(10).Build();
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("habit-1")).ReturnsAsync(habit);

        var eventData = JsonSerializer.Serialize(
            new { habitId = "habit-1", isAdded = true },
            new JsonSerializerOptions { PropertyNamingPolicy = JsonNamingPolicy.CamelCase }
        );

        // Act
        var result = await Mediator.Send(
            new UploadUserEventsCommand
            {
                UserId = "user-1",
                Events =
                [
                    new UserEventData
                    {
                        Id = "evt-1",
                        EventType = UserEventType.PremadeHabitChange,
                        EventData = eventData,
                        CreatedAt = DateTime.UtcNow,
                    },
                ],
            }
        );

        // Assert
        result.ConfirmedIds.Should().Contain("evt-1");
    }

    [Fact]
    public async Task ShouldSkipEvents_WhenDeserializationFails()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);

        var user = new UserBuilder().WithId("user-1").Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act
        var result = await Mediator.Send(
            new UploadUserEventsCommand
            {
                UserId = "user-1",
                Events =
                [
                    new UserEventData
                    {
                        Id = "evt-bad",
                        EventType = UserEventType.GrantReward,
                        EventData = "not valid json {{{",
                        CreatedAt = DateTime.UtcNow,
                    },
                ],
            }
        );

        // Assert - malformed events silently skipped
        result.ConfirmedIds.Should().NotContain("evt-bad");
    }

    [Fact]
    public async Task ShouldReturnCombinedConfirmedIds_FromAllHandlers()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);

        var user = new UserBuilder().WithId("user-1").WithGoldAmount(100).Build();
        var habit = new PremadeHabitBuilder().WithId("habit-1").WithNumberOfUsers(5).Build();

        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("habit-1")).ReturnsAsync(habit);

        var rewardEventData = JsonSerializer.Serialize(
            new
            {
                goldAmount = 3,
                expAmount = 0,
                reason = "habitCompletion",
                occurredAt = DateTime.UtcNow,
            },
            new JsonSerializerOptions { PropertyNamingPolicy = JsonNamingPolicy.CamelCase }
        );

        // Act
        var result = await Mediator.Send(
            new UploadUserEventsCommand
            {
                UserId = "user-1",
                Events =
                [
                    new UserEventData
                    {
                        Id = "evt-reward",
                        EventType = UserEventType.GrantReward,
                        EventData = rewardEventData,
                        CreatedAt = DateTime.UtcNow,
                    },
                    new UserEventData
                    {
                        Id = "evt-habit",
                        EventType = UserEventType.PremadeHabitChange,
                        EventData = JsonSerializer.Serialize(
                            new { habitId = "habit-1", isAdded = true },
                            new JsonSerializerOptions
                            {
                                PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
                            }
                        ),
                        CreatedAt = DateTime.UtcNow,
                    },
                ],
            }
        );

        // Assert - IDs from both reward and habit handlers combined
        result.ConfirmedIds.Should().Contain("evt-reward");
        result.ConfirmedIds.Should().Contain("evt-habit");
    }

    [Fact]
    public async Task ShouldCallCompleteAsync_OnceAtEnd()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);

        var user = new UserBuilder().WithId("user-1").Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Act - empty events
        await Mediator.Send(new UploadUserEventsCommand { UserId = "user-1", Events = [] });

        // Assert - CompleteAsync called once by the outer handler
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldApplyAllUserMutatingEventsInBatch_WithoutOverwritingEachOther()
    {
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);

        var userCreatedAt = new DateTime(2025, 1, 1, 0, 0, 0, DateTimeKind.Utc);
        var user = new UserBuilder()
            .WithId("user-1")
            .WithGoldAmount(100)
            .WithExpAmount(10)
            .WithSilverAmount(5)
            .WithCreatedAt(userCreatedAt)
            .Build();
        user.AvatarClass = AvatarClass.Knight;
        user.HasCompletedChecklist = false;
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Snap-to-ledger-sum baseline: tests assume sum(ledger) == user.XxxAmount.
        Uow.GoldLedgerEntries.Setup(r => r.SumForUserAsync("user-1", It.IsAny<CancellationToken>()))
            .ReturnsAsync(100);
        Uow.ExpLedgerEntries.Setup(r => r.SumForUserAsync("user-1", It.IsAny<CancellationToken>()))
            .ReturnsAsync(10);
        Uow.SilverLedgerEntries.Setup(r =>
                r.SumForUserAsync("user-1", It.IsAny<CancellationToken>())
            )
            .ReturnsAsync(5);

        var jsonOptions = new JsonSerializerOptions
        {
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
        };
        var grantEventData = JsonSerializer.Serialize(
            new
            {
                goldAmount = 7,
                expAmount = 25,
                silverAmount = 3,
                reason = "habitCompletion",
                occurredAt = new DateTime(2025, 6, 15, 12, 0, 0, DateTimeKind.Utc),
                idempotencyKey = "grant-key-1",
            },
            jsonOptions
        );
        var statsEventData = JsonSerializer.Serialize(
            new
            {
                realLifeStrength = 50,
                realLifeIntelligence = 55,
                realLifeSocial = 50,
                realLifeVitality = 55,
                realLifeClarity = 55,
                realLifeCharisma = 50,
                realLifeWillpower = 50,
            },
            jsonOptions
        );
        var usernameEventData = JsonSerializer.Serialize(new { username = "NewName" }, jsonOptions);
        // Knight baseline stats: Armor=5, Str=3, Int=1, Speed=2, Luck=1, Vit=5.
        // Exp=35 → level 1 → 0 available skill points, so every field must stay at baseline.
        var identityEventData = JsonSerializer.Serialize(
            new
            {
                armor = 5,
                strength = 3,
                intelligence = 1,
                speed = 2,
                luck = 1,
                vitality = 5,
            },
            jsonOptions
        );

        // Act
        var result = await Mediator.Send(
            new UploadUserEventsCommand
            {
                UserId = "user-1",
                Events =
                [
                    new UserEventData
                    {
                        Id = "evt-grant",
                        EventType = UserEventType.GrantReward,
                        EventData = grantEventData,
                        CreatedAt = DateTime.UtcNow,
                    },
                    new UserEventData
                    {
                        Id = "evt-checklist",
                        EventType = UserEventType.ChecklistCompleted,
                        EventData = "{}",
                        CreatedAt = DateTime.UtcNow,
                    },
                    new UserEventData
                    {
                        Id = "evt-username",
                        EventType = UserEventType.UsernameChanged,
                        EventData = usernameEventData,
                        CreatedAt = DateTime.UtcNow,
                    },
                    new UserEventData
                    {
                        Id = "evt-identity",
                        EventType = UserEventType.IdentityAttributesUpdated,
                        EventData = identityEventData,
                        CreatedAt = DateTime.UtcNow,
                    },
                    new UserEventData
                    {
                        Id = "evt-stats",
                        EventType = UserEventType.RealLifeStatsUpdated,
                        EventData = statsEventData,
                        CreatedAt = DateTime.UtcNow,
                    },
                ],
            }
        );

        // Assert - every mutation survives on the same User instance.
        result.ConfirmedIds.Should().Contain("evt-grant");
        result.ConfirmedIds.Should().Contain("evt-checklist");
        result.ConfirmedIds.Should().Contain("evt-username");
        result.ConfirmedIds.Should().Contain("evt-identity");
        result.ConfirmedIds.Should().Contain("evt-stats");

        // GrantReward currency deltas - all three must persist.
        user.GoldAmount.Should().Be(107);
        user.ExpAmount.Should().Be(35);
        user.SilverAmount.Should().Be(8);

        // Other processors' mutations must also persist.
        user.HasCompletedChecklist.Should().BeTrue();
        user.UserName.Should().Be("NewName");
        user.Armor.Should().Be(5);
        user.Strength.Should().Be(3);
        user.RealLifeStrength.Should().Be(50);
        user.RealLifeIntelligence.Should().Be(55);

        // Single persistence at the end of the batch - not once per processor.
        Uow.Users.Verify(r => r.UpdateRangeAsync(It.IsAny<IEnumerable<User>>()), Times.Once);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldThrowResetRequired_WhenAnyEventPredatesResetAt()
    {
        // Arrange - ghost GrantReward event from before the reset.
        var resetAt = new DateTime(2026, 4, 10, 12, 0, 0, DateTimeKind.Utc);
        var user = new UserBuilder().WithId("user-1").WithResetAt(resetAt).Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        var eventData = JsonSerializer.Serialize(
            new
            {
                goldAmount = 100,
                expAmount = 0,
                reason = "habitCompletion",
                occurredAt = resetAt.AddHours(-1),
            },
            new JsonSerializerOptions { PropertyNamingPolicy = JsonNamingPolicy.CamelCase }
        );

        var command = new UploadUserEventsCommand
        {
            UserId = "user-1",
            Events =
            [
                new UserEventData
                {
                    Id = "evt-ghost",
                    EventType = UserEventType.GrantReward,
                    EventData = eventData,
                    CreatedAt = resetAt.AddHours(-1),
                },
            ],
        };

        // Act
        var act = () => Mediator.Send(command);

        // Assert - whole batch rejected; no gold credited.
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(409);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.ResetRequired);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldThrowAccountDeleted_WhenUserMissingFromDatabase()
    {
        // Arrange - user was deleted on another device. HMAC middleware normally
        // catches this before the handler runs; the handler's own guard is
        // defense-in-depth for any path that might bypass HMAC in future.
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync((User?)null);

        var command = new UploadUserEventsCommand
        {
            UserId = "user-1",
            Events =
            [
                new UserEventData
                {
                    Id = "evt-1",
                    EventType = UserEventType.PremadeHabitChange,
                    EventData = "{}",
                    CreatedAt = DateTime.UtcNow,
                },
            ],
        };

        // Act
        var act = () => Mediator.Send(command);

        // Assert - whole batch rejected; no premade-stat processor leaks through.
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(409);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AccountDeleted);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldProceed_WhenAllEventsOccurAfterResetAt()
    {
        // Arrange - post-reset event, barrier passes.
        var resetAt = new DateTime(2026, 4, 10, 12, 0, 0, DateTimeKind.Utc);
        var user = new UserBuilder().WithId("user-1").WithResetAt(resetAt).Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        var eventData = JsonSerializer.Serialize(
            new
            {
                goldAmount = 5,
                expAmount = 0,
                reason = "habitCompletion",
                occurredAt = resetAt.AddHours(1),
            },
            new JsonSerializerOptions { PropertyNamingPolicy = JsonNamingPolicy.CamelCase }
        );

        // Act
        var result = await Mediator.Send(
            new UploadUserEventsCommand
            {
                UserId = "user-1",
                Events =
                [
                    new UserEventData
                    {
                        Id = "evt-ok",
                        EventType = UserEventType.GrantReward,
                        EventData = eventData,
                        CreatedAt = resetAt.AddHours(1),
                    },
                ],
            }
        );

        // Assert - event processed normally.
        result.ConfirmedIds.Should().Contain("evt-ok");
    }
}
