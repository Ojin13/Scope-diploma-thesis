using Scope.Application.Handlers.ProcessGrantReward;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain.Entities;
using Scope.Domain.Entities.ExpLedger;
using Scope.Domain.Entities.GoldLedger;
using Scope.Domain.Entities.SilverLedger;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Tests.Handlers.EventHandlers.ProcessGrantReward;

public class ProcessGrantRewardCommandHandlerTests : HandlerTestBase
{
    private static readonly DateTime UserCreatedAt = new(2025, 1, 1, 0, 0, 0, DateTimeKind.Utc);
    private static readonly DateTime ValidOccurredAt = new(2025, 6, 15, 12, 0, 0, DateTimeKind.Utc);
    private User? _currentUser;

    [Fact]
    public async Task ShouldCreateGoldLedgerEntry_WhenGoldAmountIsNonZero()
    {
        // Arrange
        SetupUser(goldAmount: 50);

        // Act
        var result = await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = 5,
                ExpAmount = 0,
                SilverAmount = 0,
                Reason = RewardReason.HabitCompletion,
                OccurredAt = ValidOccurredAt,
            }
        );

        // Assert
        result.SuccessfulIds.Should().Contain("evt-1");
        Uow.GoldLedgerEntries.Verify(
            r => r.AddRangeAsync(It.IsAny<IEnumerable<GoldLedgerEntry>>()),
            Times.Once
        );
        Uow.ExpLedgerEntries.Verify(
            r => r.AddRangeAsync(It.IsAny<IEnumerable<ExpLedgerEntry>>()),
            Times.Never
        );
    }

    [Fact]
    public async Task ShouldCreateExpLedgerEntry_WhenExpAmountIsNonZero()
    {
        // Arrange
        SetupUser(expAmount: 100);

        // Act
        var result = await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = 0,
                ExpAmount = 10,
                SilverAmount = 0,
                Reason = RewardReason.HabitCompletion,
                OccurredAt = ValidOccurredAt,
            }
        );

        // Assert
        result.SuccessfulIds.Should().Contain("evt-1");
        Uow.ExpLedgerEntries.Verify(
            r => r.AddRangeAsync(It.IsAny<IEnumerable<ExpLedgerEntry>>()),
            Times.Once
        );
        Uow.GoldLedgerEntries.Verify(
            r => r.AddRangeAsync(It.IsAny<IEnumerable<GoldLedgerEntry>>()),
            Times.Never
        );
    }

    [Fact]
    public async Task ShouldCreateBothLedgerEntries_WhenBothAmountsAreNonZero()
    {
        // Arrange
        var user = SetupUser(goldAmount: 50, expAmount: 100);

        // Act
        var result = await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = 5,
                ExpAmount = 10,
                SilverAmount = 0,
                Reason = RewardReason.HabitCompletion,
                OccurredAt = ValidOccurredAt,
            }
        );

        // Assert
        result.SuccessfulIds.Should().Contain("evt-1");
        Uow.GoldLedgerEntries.Verify(
            r => r.AddRangeAsync(It.IsAny<IEnumerable<GoldLedgerEntry>>()),
            Times.Once
        );
        Uow.ExpLedgerEntries.Verify(
            r => r.AddRangeAsync(It.IsAny<IEnumerable<ExpLedgerEntry>>()),
            Times.Once
        );
        user.GoldAmount.Should().Be(55);
        user.ExpAmount.Should().Be(110);
    }

    [Fact]
    public async Task ShouldInsertOverdrawReconciliationEntry_WhenGoldWouldGoNegative()
    {
        // Arrange
        var user = SetupUser(goldAmount: 5);

        // Act
        var result = await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = -20,
                ExpAmount = 0,
                SilverAmount = 0,
                Reason = RewardReason.ShopPurchase,
                OccurredAt = ValidOccurredAt,
            }
        );

        // Assert - balance clamps at 0 AND a compensating entry lands in the ledger
        result.SuccessfulIds.Should().Contain("evt-1");
        user.GoldAmount.Should().Be(0);
        Uow.GoldLedgerEntries.Verify(
            r =>
                r.AddRangeAsync(
                    It.Is<IEnumerable<GoldLedgerEntry>>(entries =>
                        entries.Any(e =>
                            e.Reason == RewardReason.OverdrawReconciliation && e.Amount == 15
                        )
                    )
                ),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldInsertOverdrawReconciliationEntry_WhenExpWouldGoNegative()
    {
        // Arrange
        var user = SetupUser(expAmount: 10);

        // Act
        var result = await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = 0,
                ExpAmount = -50,
                SilverAmount = 0,
                Reason = RewardReason.ShopPurchase,
                OccurredAt = ValidOccurredAt,
            }
        );

        // Assert
        result.SuccessfulIds.Should().Contain("evt-1");
        user.ExpAmount.Should().Be(0);
        Uow.ExpLedgerEntries.Verify(
            r =>
                r.AddRangeAsync(
                    It.Is<IEnumerable<ExpLedgerEntry>>(entries =>
                        entries.Any(e =>
                            e.Reason == RewardReason.OverdrawReconciliation && e.Amount == 40
                        )
                    )
                ),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldInsertOverdrawReconciliationEntry_WhenSilverWouldGoNegative()
    {
        // Arrange
        var user = SetupUser(silverAmount: 3);

        // Act
        var result = await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = 0,
                ExpAmount = 0,
                SilverAmount = -10,
                Reason = RewardReason.WishlistPurchase,
                OccurredAt = ValidOccurredAt,
            }
        );

        // Assert
        result.SuccessfulIds.Should().Contain("evt-1");
        user.SilverAmount.Should().Be(0);
        Uow.SilverLedgerEntries.Verify(
            r =>
                r.AddRangeAsync(
                    It.Is<IEnumerable<SilverLedgerEntry>>(entries =>
                        entries.Any(e =>
                            e.Reason == RewardReason.OverdrawReconciliation && e.Amount == 7
                        )
                    )
                ),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldNotInsertReconciliationEntry_WhenBalanceStaysNonNegative()
    {
        // Arrange - spending less than current balance, no reconciliation needed
        var user = SetupUser(goldAmount: 100);

        // Act
        await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = -30,
                ExpAmount = 0,
                SilverAmount = 0,
                Reason = RewardReason.ShopPurchase,
                OccurredAt = ValidOccurredAt,
            }
        );

        // Assert - user balance correct, no reconciliation entry
        user.GoldAmount.Should().Be(70);
        Uow.GoldLedgerEntries.Verify(
            r =>
                r.AddRangeAsync(
                    It.Is<IEnumerable<GoldLedgerEntry>>(entries =>
                        entries.Any(e => e.Reason == RewardReason.OverdrawReconciliation)
                    )
                ),
            Times.Never
        );
    }

    [Fact]
    public async Task ShouldNotInsertReconciliationEntry_WhenIntermediateNegativeRecoversWithinBatch()
    {
        // Arrange - spend dips balance below 0 temporarily, but a later earn in the same
        // batch brings it back positive. No reconciliation needed at end-of-batch.
        var user = SetupUser(goldAmount: 100);

        // Act
        await Mediator.Send(
            new ProcessGrantRewardCommand
            {
                UserId = "user-1",
                User = _currentUser!,
                Events =
                [
                    new GrantRewardEvent
                    {
                        EventId = "evt-spend",
                        GoldAmount = -200,
                        ExpAmount = 0,
                        SilverAmount = 0,
                        Reason = RewardReason.ShopPurchase,
                        OccurredAt = ValidOccurredAt,
                    },
                    new GrantRewardEvent
                    {
                        EventId = "evt-earn",
                        GoldAmount = 150,
                        ExpAmount = 0,
                        SilverAmount = 0,
                        Reason = RewardReason.HabitCompletion,
                        OccurredAt = ValidOccurredAt,
                    },
                ],
            }
        );

        // Assert - final balance is 100 - 200 + 150 = 50, no reconciliation needed
        user.GoldAmount.Should().Be(50);
        Uow.GoldLedgerEntries.Verify(
            r =>
                r.AddRangeAsync(
                    It.Is<IEnumerable<GoldLedgerEntry>>(entries =>
                        entries.Any(e => e.Reason == RewardReason.OverdrawReconciliation)
                    )
                ),
            Times.Never
        );
    }

    [Fact]
    public async Task ShouldInsertSingleReconciliationEntryPerCurrency_WhenMultipleEventsOverdraw()
    {
        // Arrange - three successive spend events each push gold further below 0. We expect
        // exactly one reconciliation entry per currency at end-of-batch, not one per event.
        var user = SetupUser(goldAmount: 50);

        // Act
        await Mediator.Send(
            new ProcessGrantRewardCommand
            {
                UserId = "user-1",
                User = _currentUser!,
                Events =
                [
                    new GrantRewardEvent
                    {
                        EventId = "evt-1",
                        GoldAmount = -30,
                        ExpAmount = 0,
                        SilverAmount = 0,
                        Reason = RewardReason.ShopPurchase,
                        OccurredAt = ValidOccurredAt,
                    },
                    new GrantRewardEvent
                    {
                        EventId = "evt-2",
                        GoldAmount = -40,
                        ExpAmount = 0,
                        SilverAmount = 0,
                        Reason = RewardReason.ShopPurchase,
                        OccurredAt = ValidOccurredAt,
                    },
                    new GrantRewardEvent
                    {
                        EventId = "evt-3",
                        GoldAmount = -20,
                        ExpAmount = 0,
                        SilverAmount = 0,
                        Reason = RewardReason.ShopPurchase,
                        OccurredAt = ValidOccurredAt,
                    },
                ],
            }
        );

        // Assert - balance clamps at 0, exactly one reconciliation entry for the total shortfall.
        // Total spend: 90, starting at 50, shortfall = 40.
        user.GoldAmount.Should().Be(0);
        Uow.GoldLedgerEntries.Verify(
            r =>
                r.AddRangeAsync(
                    It.Is<IEnumerable<GoldLedgerEntry>>(entries =>
                        entries.Any(e =>
                            e.Reason == RewardReason.OverdrawReconciliation && e.Amount == 40
                        )
                    )
                ),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldKeepLedgerSumEqualToStoredBalance_AfterReconciliation()
    {
        // Arrange - capture all gold ledger entries that land in the repository so we can
        // assert the invariant: sum(ledger) == User.GoldAmount.
        var user = SetupUser(goldAmount: 20);
        var capturedEntries = new List<GoldLedgerEntry>();
        Uow.GoldLedgerEntries.Setup(r => r.AddRangeAsync(It.IsAny<IEnumerable<GoldLedgerEntry>>()))
            .Callback<IEnumerable<GoldLedgerEntry>>(entries => capturedEntries.AddRange(entries))
            .Returns(Task.CompletedTask);

        // Act - a single -50 spend against a balance of 20 triggers reconciliation
        await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = -50,
                ExpAmount = 0,
                SilverAmount = 0,
                Reason = RewardReason.ShopPurchase,
                OccurredAt = ValidOccurredAt,
            }
        );

        // Assert: stored balance 0; delta applied to balance equals delta in
        // the ledger (-50 spend + 30 reconciliation = -20, matching 20 -> 0).
        user.GoldAmount.Should().Be(0);
        capturedEntries.Sum(e => e.Amount).Should().Be(-20);
    }

    [Fact]
    public async Task ShouldReturnEmpty_WhenUserIdDoesNotMatchCurrentUser()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-2");

        // Act
        var result = await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = 5,
                ExpAmount = 0,
                SilverAmount = 0,
                Reason = RewardReason.HabitCompletion,
                OccurredAt = ValidOccurredAt,
            }
        );

        // Assert
        result.SuccessfulIds.Should().BeEmpty();
    }

    [Fact]
    public async Task ShouldProcessMultipleEvents_AndReturnAllSuccessfulIds()
    {
        // Arrange
        SetupUser(goldAmount: 100, expAmount: 50);

        // Act
        var result = await Mediator.Send(
            new ProcessGrantRewardCommand
            {
                UserId = "user-1",
                User = _currentUser!,
                Events =
                [
                    new GrantRewardEvent
                    {
                        EventId = "evt-1",
                        GoldAmount = 5,
                        ExpAmount = 10,
                        SilverAmount = 0,
                        Reason = RewardReason.HabitCompletion,
                        OccurredAt = ValidOccurredAt,
                    },
                    new GrantRewardEvent
                    {
                        EventId = "evt-2",
                        GoldAmount = -10,
                        ExpAmount = 0,
                        SilverAmount = 0,
                        Reason = RewardReason.ShopPurchase,
                        OccurredAt = ValidOccurredAt,
                    },
                ],
            }
        );

        // Assert
        result.SuccessfulIds.Should().HaveCount(2);
        result.SuccessfulIds.Should().Contain("evt-1");
        result.SuccessfulIds.Should().Contain("evt-2");
    }

    [Fact]
    public async Task ShouldRejectExpButConfirmEvent_WhenOccurredAtIsBeforeUserRegistration()
    {
        // Arrange
        var user = SetupUser(expAmount: 100);
        var beforeRegistration = UserCreatedAt.AddDays(-1);

        // Act
        var result = await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = 5,
                ExpAmount = 10,
                SilverAmount = 0,
                Reason = RewardReason.HabitCompletion,
                OccurredAt = beforeRegistration,
            }
        );

        // Assert - event is confirmed (so client doesn't resend) but no ledger entries created
        result.SuccessfulIds.Should().Contain("evt-1");
        Uow.GoldLedgerEntries.Verify(
            r => r.AddRangeAsync(It.IsAny<IEnumerable<GoldLedgerEntry>>()),
            Times.Never
        );
        Uow.ExpLedgerEntries.Verify(
            r => r.AddRangeAsync(It.IsAny<IEnumerable<ExpLedgerEntry>>()),
            Times.Never
        );
        user.GoldAmount.Should().Be(0);
        user.ExpAmount.Should().Be(100);
    }

    [Fact]
    public async Task ShouldSkipGoldLedgerEntry_WhenIdempotencyKeyAlreadyExists()
    {
        // Arrange - simulate the same event having been processed before by pre-seeding the
        // dedup lookup with the key the incoming event will carry.
        var user = SetupUser(goldAmount: 50);
        const string dedupKey = "already-applied-key";
        Uow.GoldLedgerEntries.Setup(r =>
                r.FindExistingIdempotencyKeysAsync(
                    It.IsAny<string>(),
                    It.IsAny<IEnumerable<string>>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(new HashSet<string> { dedupKey });

        // Act
        var result = await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = 10,
                ExpAmount = 0,
                SilverAmount = 0,
                Reason = RewardReason.HabitCompletion,
                OccurredAt = ValidOccurredAt,
                IdempotencyKey = dedupKey,
            }
        );

        // Assert - event is confirmed (idempotent success) but no new ledger entry, no balance change.
        result.SuccessfulIds.Should().Contain("evt-1");
        user.GoldAmount.Should().Be(50);
        Uow.GoldLedgerEntries.Verify(
            r => r.AddRangeAsync(It.IsAny<IEnumerable<GoldLedgerEntry>>()),
            Times.Never
        );
    }

    [Fact]
    public async Task ShouldSkipExpLedgerEntry_WhenIdempotencyKeyAlreadyExists()
    {
        // Arrange
        var user = SetupUser(expAmount: 100);
        const string dedupKey = "already-applied-exp";
        Uow.ExpLedgerEntries.Setup(r =>
                r.FindExistingIdempotencyKeysAsync(
                    It.IsAny<string>(),
                    It.IsAny<IEnumerable<string>>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(new HashSet<string> { dedupKey });

        // Act
        var result = await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = 0,
                ExpAmount = 25,
                SilverAmount = 0,
                Reason = RewardReason.HabitCompletion,
                OccurredAt = ValidOccurredAt,
                IdempotencyKey = dedupKey,
            }
        );

        // Assert
        result.SuccessfulIds.Should().Contain("evt-1");
        user.ExpAmount.Should().Be(100);
        Uow.ExpLedgerEntries.Verify(
            r => r.AddRangeAsync(It.IsAny<IEnumerable<ExpLedgerEntry>>()),
            Times.Never
        );
    }

    [Fact]
    public async Task ShouldSkipSilverLedgerEntry_WhenIdempotencyKeyAlreadyExists()
    {
        // Arrange
        var user = SetupUser(silverAmount: 40);
        const string dedupKey = "already-applied-silver";
        Uow.SilverLedgerEntries.Setup(r =>
                r.FindExistingIdempotencyKeysAsync(
                    It.IsAny<string>(),
                    It.IsAny<IEnumerable<string>>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(new HashSet<string> { dedupKey });

        // Act
        var result = await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = 0,
                ExpAmount = 0,
                SilverAmount = 15,
                Reason = RewardReason.TaskCompletion,
                OccurredAt = ValidOccurredAt,
                IdempotencyKey = dedupKey,
            }
        );

        // Assert
        result.SuccessfulIds.Should().Contain("evt-1");
        user.SilverAmount.Should().Be(40);
        Uow.SilverLedgerEntries.Verify(
            r => r.AddRangeAsync(It.IsAny<IEnumerable<SilverLedgerEntry>>()),
            Times.Never
        );
    }

    [Fact]
    public async Task ShouldPersistIdempotencyKey_OnNewLedgerEntry()
    {
        // Arrange
        SetupUser(goldAmount: 0);
        const string key = "shopPurchase:abc123";

        // Act
        await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = 25,
                ExpAmount = 0,
                SilverAmount = 0,
                Reason = RewardReason.ShopPurchase,
                OccurredAt = ValidOccurredAt,
                IdempotencyKey = key,
            }
        );

        // Assert - the ledger entry carries the key so future retries can be recognized.
        Uow.GoldLedgerEntries.Verify(
            r =>
                r.AddRangeAsync(
                    It.Is<IEnumerable<GoldLedgerEntry>>(entries =>
                        entries.Any(e => e.IdempotencyKey == key)
                    )
                ),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldHandleMixedBatch_ProcessingNewEventsAndSkippingDuplicates()
    {
        // Arrange - pre-seed one key as already-applied; another should process normally.
        var user = SetupUser(goldAmount: 100);
        const string seenKey = "seen-key";
        Uow.GoldLedgerEntries.Setup(r =>
                r.FindExistingIdempotencyKeysAsync(
                    It.IsAny<string>(),
                    It.IsAny<IEnumerable<string>>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(new HashSet<string> { seenKey });

        // Act
        var result = await Mediator.Send(
            new ProcessGrantRewardCommand
            {
                UserId = "user-1",
                User = _currentUser!,
                Events =
                [
                    new GrantRewardEvent
                    {
                        EventId = "evt-dup",
                        GoldAmount = 50,
                        ExpAmount = 0,
                        SilverAmount = 0,
                        Reason = RewardReason.HabitCompletion,
                        OccurredAt = ValidOccurredAt,
                        IdempotencyKey = seenKey,
                    },
                    new GrantRewardEvent
                    {
                        EventId = "evt-new",
                        GoldAmount = 10,
                        ExpAmount = 0,
                        SilverAmount = 0,
                        Reason = RewardReason.HabitCompletion,
                        OccurredAt = ValidOccurredAt,
                        IdempotencyKey = "fresh-key",
                    },
                ],
            }
        );

        // Assert - both confirmed; only the fresh event mutated balance.
        result.SuccessfulIds.Should().HaveCount(2);
        result.SuccessfulIds.Should().Contain(new[] { "evt-dup", "evt-new" });
        user.GoldAmount.Should().Be(110);
    }

    [Fact]
    public async Task ShouldDedupWithinSameBatch_WhenTwoEventsShareIdempotencyKey()
    {
        // Arrange - both events carry the same key. Only the first should apply; the second
        // is a duplicate from the same upload (e.g. a client bug that queued twice).
        var user = SetupUser(goldAmount: 0);
        const string sharedKey = "shared-batch-key";

        // Act
        var result = await Mediator.Send(
            new ProcessGrantRewardCommand
            {
                UserId = "user-1",
                User = _currentUser!,
                Events =
                [
                    new GrantRewardEvent
                    {
                        EventId = "evt-a",
                        GoldAmount = 20,
                        ExpAmount = 0,
                        SilverAmount = 0,
                        Reason = RewardReason.HabitCompletion,
                        OccurredAt = ValidOccurredAt,
                        IdempotencyKey = sharedKey,
                    },
                    new GrantRewardEvent
                    {
                        EventId = "evt-b",
                        GoldAmount = 20,
                        ExpAmount = 0,
                        SilverAmount = 0,
                        Reason = RewardReason.HabitCompletion,
                        OccurredAt = ValidOccurredAt,
                        IdempotencyKey = sharedKey,
                    },
                ],
            }
        );

        // Assert - both ids confirmed; balance only mutated once (20, not 40).
        result.SuccessfulIds.Should().HaveCount(2);
        user.GoldAmount.Should().Be(20);
    }

    [Fact]
    public async Task ShouldProcessEventNormally_WhenIdempotencyKeyIsNull()
    {
        // Arrange - events from pre-rollout clients have no key. They fall back to UUID-only
        // semantics at the client side and the backend doesn't dedup (nothing to match against).
        var user = SetupUser(goldAmount: 10);

        // Act
        var result = await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = 5,
                ExpAmount = 0,
                SilverAmount = 0,
                Reason = RewardReason.HabitCompletion,
                OccurredAt = ValidOccurredAt,
                IdempotencyKey = null,
            }
        );

        // Assert - event processed as before, balance updated.
        result.SuccessfulIds.Should().Contain("evt-1");
        user.GoldAmount.Should().Be(15);
    }

    [Fact]
    public async Task ShouldDedupPerCurrency_WhenKeyExistsInOneLedgerButNotOthers()
    {
        // Arrange - event grants gold + exp + silver. Dedup hits only on silver; gold and
        // exp should still process normally (per-currency dedup, not per-event).
        var user = SetupUser(goldAmount: 0, expAmount: 0, silverAmount: 0);
        const string key = "cross-ledger-key";
        Uow.SilverLedgerEntries.Setup(r =>
                r.FindExistingIdempotencyKeysAsync(
                    It.IsAny<string>(),
                    It.IsAny<IEnumerable<string>>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(new HashSet<string> { key });

        // Act
        await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-1",
                GoldAmount = 10,
                ExpAmount = 20,
                SilverAmount = 5,
                Reason = RewardReason.HabitCompletion,
                OccurredAt = ValidOccurredAt,
                IdempotencyKey = key,
            }
        );

        // Assert - gold and exp grant through; silver skipped.
        user.GoldAmount.Should().Be(10);
        user.ExpAmount.Should().Be(20);
        user.SilverAmount.Should().Be(0);
    }

    private User SetupUser(int goldAmount = 0, int expAmount = 0, int silverAmount = 0)
    {
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var user = new UserBuilder()
            .WithId("user-1")
            .WithGoldAmount(goldAmount)
            .WithExpAmount(expAmount)
            .WithSilverAmount(silverAmount)
            .WithCreatedAt(UserCreatedAt)
            .Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // The handler snaps user balances to ledger sums at the start of
        // each batch. Tests assume sum(ledger) == user.XxxAmount unless they
        // override, otherwise the snap would zero the starting balance.
        Uow.GoldLedgerEntries.Setup(r => r.SumForUserAsync("user-1", It.IsAny<CancellationToken>()))
            .ReturnsAsync(goldAmount);
        Uow.ExpLedgerEntries.Setup(r => r.SumForUserAsync("user-1", It.IsAny<CancellationToken>()))
            .ReturnsAsync(expAmount);
        Uow.SilverLedgerEntries.Setup(r =>
                r.SumForUserAsync("user-1", It.IsAny<CancellationToken>())
            )
            .ReturnsAsync(silverAmount);

        _currentUser = user;
        return user;
    }

    private Task<ProcessGrantRewardResult> SendRewardCommand(GrantRewardEvent rewardEvent)
    {
        return Mediator.Send(
            new ProcessGrantRewardCommand
            {
                User = _currentUser!,
                UserId = "user-1",
                Events = [rewardEvent],
            }
        );
    }

    [Fact]
    public async Task ShouldSnapUserBalanceToLedgerSum_BeforeApplyingBatchDeltas()
    {
        // Each batch starts by snapping User.{Currency}Amount to the ledger
        // sum, so pre-existing drift self-heals. Scenario: ExpAmount has
        // drifted to 60 (an earlier bug lost 75 XP) but the ledger sums to
        // 135. A +25 grant should land at 160, not 85.
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var user = new UserBuilder()
            .WithId("user-1")
            .WithGoldAmount(15)
            .WithExpAmount(60) // drifted value
            .WithSilverAmount(2) // drifted value
            .WithCreatedAt(UserCreatedAt)
            .Build();
        Uow.Users.Setup(r => r.GetByIdAsync("user-1")).ReturnsAsync(user);

        // Ledger is authoritative and shows the true balance.
        Uow.GoldLedgerEntries.Setup(r => r.SumForUserAsync("user-1", It.IsAny<CancellationToken>()))
            .ReturnsAsync(15);
        Uow.ExpLedgerEntries.Setup(r => r.SumForUserAsync("user-1", It.IsAny<CancellationToken>()))
            .ReturnsAsync(135);
        Uow.SilverLedgerEntries.Setup(r =>
                r.SumForUserAsync("user-1", It.IsAny<CancellationToken>())
            )
            .ReturnsAsync(5);

        _currentUser = user;

        // Act - one more +25 XP grant, +3 silver grant.
        await SendRewardCommand(
            new GrantRewardEvent
            {
                EventId = "evt-heal",
                GoldAmount = 0,
                ExpAmount = 25,
                SilverAmount = 3,
                Reason = RewardReason.HabitCompletion,
                OccurredAt = ValidOccurredAt,
            }
        );

        // Assert - drift closed AND new delta applied on top of the authoritative sum.
        user.GoldAmount.Should().Be(15); // unchanged (no drift, no delta)
        user.ExpAmount.Should().Be(160); // 135 (snapped) + 25 (grant) = 160, not 60 + 25 = 85
        user.SilverAmount.Should().Be(8); // 5 (snapped) + 3 (grant) = 8, not 2 + 3 = 5
    }
}
