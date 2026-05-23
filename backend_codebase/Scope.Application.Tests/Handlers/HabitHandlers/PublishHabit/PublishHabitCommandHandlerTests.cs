using Scope.Application.Handlers.PublishHabit;
using Scope.Application.Tests.TestUtilities;
using Scope.Domain;
using Scope.Domain.Entities.Habits;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.HabitHandlers.PublishHabit;

public class PublishHabitCommandHandlerTests : HandlerTestBase
{
    private PublishHabitCommand CreateCommand(bool isGlobalUnit = false) =>
        new()
        {
            UserId = "user-1",
            HabitName = "Test Habit",
            Description = "Description",
            IsBadHabit = false,
            IconCode = "0xe001",
            CategoryType = HabitCategoryType.Fitness,
            HabitUnit = new PublishHabitUnitData
            {
                Id = "unit-1",
                Name = "Times",
                UnitType = UnitType.Times,
                IsGlobal = isGlobalUnit,
            },
            HabitInterval = new PublishHabitIntervalData
            {
                GoalIntervalType = GoalIntervalType.PerDay,
                ShowHabitIntervalType = ShowHabitIntervalType.Daily,
                ShowHabitOnDays = "1111111",
                CompletionGoal = 1.0,
                HabitUnitId = "unit-1",
                GoalUnitId = "unit-1",
            },
        };

    [Fact]
    public async Task ShouldCreatePremadeHabit_WithNewUnitAndInterval_WhenUnitIsNotGlobal()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");

        // Act
        var result = await Mediator.Send(CreateCommand(isGlobalUnit: false));

        // Assert

        result.PremadeHabitId.Should().NotBeNullOrEmpty();
        Uow.HabitUnits.Verify(
            r => r.AddAsync(It.Is<HabitUnit>(u => u.IsTemplate == true && u.UserId == null)),
            Times.Once
        );
        Uow.HabitIntervals.Verify(r => r.AddAsync(It.IsAny<HabitInterval>()), Times.Once);
        Uow.PremadeHabits.Verify(r => r.AddAsync(It.IsAny<PremadeHabit>()), Times.Once);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldReuseExistingUnit_WhenUnitIsGlobal()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");

        // Act
        await Mediator.Send(CreateCommand(isGlobalUnit: true));

        // Assert

        // Should NOT create a new unit when using a global one
        Uow.HabitUnits.Verify(r => r.AddAsync(It.IsAny<HabitUnit>()), Times.Never);
        Uow.PremadeHabits.Verify(
            r =>
                r.AddAsync(
                    It.Is<PremadeHabit>(h =>
                        h.UnitId == "unit-1" // uses existing global unit
                    )
                ),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenUserIdMismatch()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("different-user");

        // Act
        var act = async () => await Mediator.Send(CreateCommand());

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(403);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldSetAuthorIdToCurrentUser()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");

        // Act
        await Mediator.Send(CreateCommand());

        // Assert
        Uow.PremadeHabits.Verify(
            r => r.AddAsync(It.Is<PremadeHabit>(h => h.AuthorId == "user-1")),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldSetNumberOfUsersToZero()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");

        // Act
        await Mediator.Send(CreateCommand());

        // Assert
        Uow.PremadeHabits.Verify(
            r => r.AddAsync(It.Is<PremadeHabit>(h => h.NumberOfUsers == 0)),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldStoreStats_WhenValidGoodHabitStats()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var command = CreateCommand() with { StatStrength = 3, StatIntelligence = 2 };

        // Act
        await Mediator.Send(command);

        // Assert

        Uow.PremadeHabits.Verify(
            r =>
                r.AddAsync(
                    It.Is<PremadeHabit>(h =>
                        h.StatStrength == 3
                        && h.StatIntelligence == 2
                        && h.StatSocial == null
                        && h.StatVitality == null
                        && h.StatClarity == null
                    )
                ),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldThrowInvalidHabitStats_WhenGoodHabitStatSumExceedsFive()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var command = CreateCommand() with { StatStrength = 3, StatIntelligence = 3 };

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(400);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidHabitStats);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldThrowInvalidHabitStats_WhenGoodHabitHasNegativeStat()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var command = CreateCommand() with { StatStrength = -1 };

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(400);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidHabitStats);
    }

    [Fact]
    public async Task ShouldThrowInvalidHabitStats_WhenBadHabitHasPositiveStat()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var command = CreateCommand() with { IsBadHabit = true, StatStrength = 1 };

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(400);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidHabitStats);
    }

    [Fact]
    public async Task ShouldThrowInvalidHabitStats_WhenBadHabitStatBelowMinusTen()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        var command = CreateCommand() with { IsBadHabit = true, StatStrength = -11 };

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(400);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidHabitStats);
    }
}
