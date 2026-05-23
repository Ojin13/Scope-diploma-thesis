using Scope.Application.Handlers.Arena.PurchaseArenaEntry;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities;
using Scope.Domain.Entities.GoldLedger;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.Arena.PurchaseArenaEntry;

public class PurchaseArenaEntryCommandHandlerTests : HandlerTestBase
{
    private const string UserId = "user-1";
    private const int Cost = 40;
    private const string IdempotencyKey = "idem-key-1";

    public PurchaseArenaEntryCommandHandlerTests()
    {
        CurrentUserService.Setup(s => s.UserId).Returns(UserId);

        // Default: no existing idempotency keys; default chargecomputation returns zero.
        Uow.GoldLedgerEntries.Setup(r =>
                r.FindExistingIdempotencyKeysAsync(
                    UserId,
                    It.IsAny<IEnumerable<string>>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync([]);
        Uow.GoldLedgerEntries.Setup(r => r.SumForUserAsync(UserId, It.IsAny<CancellationToken>()))
            .ReturnsAsync(0);

        Uow.JournalEntries.Setup(r =>
                r.HasEntryCreatedSinceAsync(
                    UserId,
                    It.IsAny<DateTime>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(false);
        Uow.GoldLedgerEntries.Setup(r =>
                r.CountByReasonSinceAsync(
                    UserId,
                    RewardReason.ArenaEntryPurchase,
                    It.IsAny<DateTime>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(0);
        Uow.ArenaFights.Setup(r =>
                r.CountCreatedSinceAsync(
                    UserId,
                    It.IsAny<DateTime>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(0);
    }

    [Fact]
    public async Task ShouldDeductGoldAndInsertLedgerEntry_WhenUserHasEnoughGold()
    {
        var user = SetupUser(goldAmount: 100);
        Uow.GoldLedgerEntries.Setup(r => r.SumForUserAsync(UserId, It.IsAny<CancellationToken>()))
            .ReturnsAsync(100);

        var result = await Mediator.Send(
            new PurchaseArenaEntryCommand { IdempotencyKey = IdempotencyKey, Cost = Cost }
        );

        result.GoldAmount.Should().Be(60);
        user.GoldAmount.Should().Be(60);

        Uow.GoldLedgerEntries.Verify(
            r =>
                r.AddRangeAsync(
                    It.Is<IEnumerable<GoldLedgerEntry>>(entries => IsExpectedPurchaseEntry(entries))
                ),
            Times.Once
        );
        Uow.Users.Verify(r => r.UpdateRangeAsync(It.IsAny<IEnumerable<User>>()), Times.Once);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldThrowInsufficientGold_WhenUserCannotAfford()
    {
        SetupUser(goldAmount: 10);
        Uow.GoldLedgerEntries.Setup(r => r.SumForUserAsync(UserId, It.IsAny<CancellationToken>()))
            .ReturnsAsync(10);

        var act = async () =>
            await Mediator.Send(
                new PurchaseArenaEntryCommand { IdempotencyKey = IdempotencyKey, Cost = Cost }
            );

        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InsufficientGold);
        ex.Which.StatusCode.Should().Be(400);

        Uow.GoldLedgerEntries.Verify(
            r => r.AddRangeAsync(It.IsAny<IEnumerable<GoldLedgerEntry>>()),
            Times.Never
        );
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never);
    }

    [Fact]
    public async Task ShouldNotDoubleCharge_WhenIdempotencyKeyAlreadyProcessed()
    {
        var user = SetupUser(goldAmount: 100);
        Uow.GoldLedgerEntries.Setup(r => r.SumForUserAsync(UserId, It.IsAny<CancellationToken>()))
            .ReturnsAsync(100);
        Uow.GoldLedgerEntries.Setup(r =>
                r.FindExistingIdempotencyKeysAsync(
                    UserId,
                    It.IsAny<IEnumerable<string>>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync([IdempotencyKey]);

        var result = await Mediator.Send(
            new PurchaseArenaEntryCommand { IdempotencyKey = IdempotencyKey, Cost = Cost }
        );

        result.GoldAmount.Should().Be(100);
        user.GoldAmount.Should().Be(100);
        Uow.GoldLedgerEntries.Verify(
            r => r.AddRangeAsync(It.IsAny<IEnumerable<GoldLedgerEntry>>()),
            Times.Never
        );
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never);
    }

    [Fact]
    public async Task ShouldThrowInvalidCost_WhenCostIsNotPositive()
    {
        SetupUser(goldAmount: 100);

        var act = async () =>
            await Mediator.Send(
                new PurchaseArenaEntryCommand { IdempotencyKey = IdempotencyKey, Cost = 0 }
            );

        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidArenaEntryCost);
    }

    [Fact]
    public async Task ShouldReturnFreshCharges_AfterPurchase()
    {
        SetupUser(goldAmount: 100);
        Uow.GoldLedgerEntries.Setup(r => r.SumForUserAsync(UserId, It.IsAny<CancellationToken>()))
            .ReturnsAsync(100);
        Uow.JournalEntries.Setup(r =>
                r.HasEntryCreatedSinceAsync(
                    UserId,
                    It.IsAny<DateTime>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(true);
        Uow.GoldLedgerEntries.Setup(r =>
                r.CountByReasonSinceAsync(
                    UserId,
                    RewardReason.ArenaEntryPurchase,
                    It.IsAny<DateTime>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(1);

        var result = await Mediator.Send(
            new PurchaseArenaEntryCommand { IdempotencyKey = IdempotencyKey, Cost = Cost }
        );

        result.Charges.Free.Should().Be(4);
        result.Charges.Purchased.Should().Be(1);
        result.Charges.Available.Should().Be(5);
    }

    [Fact]
    public async Task ShouldSnapDriftedGold_BeforeBalanceCheck()
    {
        // User entity says 100g, ledger truth is 10g. Purchase should fail because
        // the ledger snap resets user.GoldAmount to 10 before the affordability check.
        var user = SetupUser(goldAmount: 100);
        Uow.GoldLedgerEntries.Setup(r => r.SumForUserAsync(UserId, It.IsAny<CancellationToken>()))
            .ReturnsAsync(10);

        var act = async () =>
            await Mediator.Send(
                new PurchaseArenaEntryCommand { IdempotencyKey = IdempotencyKey, Cost = Cost }
            );

        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InsufficientGold);
        user.GoldAmount.Should().Be(10);
    }

    private static bool IsExpectedPurchaseEntry(IEnumerable<GoldLedgerEntry> entries)
    {
        var list = entries.ToList();
        return list.Count == 1
            && list[0].Amount == -Cost
            && list[0].Reason == RewardReason.ArenaEntryPurchase
            && list[0].IdempotencyKey == IdempotencyKey
            && list[0].UserId == UserId;
    }

    private User SetupUser(int goldAmount)
    {
        var user = new UserBuilder().WithId(UserId).WithGoldAmount(goldAmount).Build();
        Uow.Users.Setup(r => r.GetByIdAsync(UserId)).ReturnsAsync(user);
        return user;
    }
}
