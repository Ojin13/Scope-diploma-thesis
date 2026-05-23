using Scope.Application.Handlers.Arena.GetArenaCharges;
using Scope.Application.Tests.TestUtilities;
using Scope.Domain.Entities;

namespace Scope.Application.Tests.Handlers.Arena.GetArenaCharges;

public class GetArenaChargesQueryHandlerTests : HandlerTestBase
{
    private const string UserId = "user-1";

    public GetArenaChargesQueryHandlerTests()
    {
        CurrentUserService.Setup(s => s.UserId).Returns(UserId);
    }

    [Fact]
    public async Task ShouldGrantFourFreeCharges_WhenUserJournaledToday()
    {
        SetupRepos(hasJournalEntry: true, purchasedToday: 0, fightsToday: 0);

        var result = await Mediator.Send(new GetArenaChargesQuery());

        result.Free.Should().Be(4);
        result.Purchased.Should().Be(0);
        result.Used.Should().Be(0);
        result.Available.Should().Be(4);
        result.HasJournalEntryToday.Should().BeTrue();
    }

    [Fact]
    public async Task ShouldGrantNoFreeCharges_WhenUserHasNotJournaledToday()
    {
        SetupRepos(hasJournalEntry: false, purchasedToday: 0, fightsToday: 0);

        var result = await Mediator.Send(new GetArenaChargesQuery());

        result.Free.Should().Be(0);
        result.Available.Should().Be(0);
        result.HasJournalEntryToday.Should().BeFalse();
    }

    [Fact]
    public async Task ShouldIncludePurchasedCharges_OnTopOfFreeCharges()
    {
        SetupRepos(hasJournalEntry: true, purchasedToday: 2, fightsToday: 0);

        var result = await Mediator.Send(new GetArenaChargesQuery());

        result.Free.Should().Be(4);
        result.Purchased.Should().Be(2);
        result.Available.Should().Be(6);
    }

    [Fact]
    public async Task ShouldSubtractUsedFights_FromTotalCharges()
    {
        SetupRepos(hasJournalEntry: true, purchasedToday: 1, fightsToday: 3);

        var result = await Mediator.Send(new GetArenaChargesQuery());

        result.Used.Should().Be(3);
        // 4 free + 1 purchased - 3 used = 2
        result.Available.Should().Be(2);
    }

    [Fact]
    public async Task ShouldClampAvailableToZero_WhenFightsExceedTotal()
    {
        SetupRepos(hasJournalEntry: false, purchasedToday: 1, fightsToday: 5);

        var result = await Mediator.Send(new GetArenaChargesQuery());

        result.Available.Should().Be(0);
    }

    [Fact]
    public async Task ShouldAllowPurchasedOnlyCharges_WhenNoJournalToday()
    {
        SetupRepos(hasJournalEntry: false, purchasedToday: 3, fightsToday: 1);

        var result = await Mediator.Send(new GetArenaChargesQuery());

        result.Free.Should().Be(0);
        result.Purchased.Should().Be(3);
        result.Available.Should().Be(2);
    }

    private void SetupRepos(bool hasJournalEntry, int purchasedToday, int fightsToday)
    {
        Uow.JournalEntries.Setup(r =>
                r.HasEntryCreatedSinceAsync(
                    UserId,
                    It.IsAny<DateTime>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(hasJournalEntry);
        Uow.GoldLedgerEntries.Setup(r =>
                r.CountByReasonSinceAsync(
                    UserId,
                    RewardReason.ArenaEntryPurchase,
                    It.IsAny<DateTime>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(purchasedToday);
        Uow.ArenaFights.Setup(r =>
                r.CountCreatedSinceAsync(
                    UserId,
                    It.IsAny<DateTime>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(fightsToday);
    }
}
