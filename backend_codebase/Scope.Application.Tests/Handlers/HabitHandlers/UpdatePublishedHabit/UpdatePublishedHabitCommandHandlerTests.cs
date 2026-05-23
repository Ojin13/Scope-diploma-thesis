using Scope.Application.Handlers.UpdatePublishedHabit;
using Scope.Application.Tests.TestUtilities;
using Scope.Application.Tests.TestUtilities.TestDataBuilders;
using Scope.Domain;
using Scope.Domain.Entities.Habits;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.HabitHandlers.UpdatePublishedHabit;

public class UpdatePublishedHabitCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldUpdateHabitAndInterval_WhenAuthorIsValid()
    {
        // Arrange
        var habit = new PremadeHabitBuilder()
            .WithId("ph-1")
            .WithAuthorId("user-1")
            .WithIntervalId("int-1")
            .Build();
        var interval = new HabitIntervalBuilder().WithId("int-1").Build();

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("ph-1")).ReturnsAsync(habit);
        Uow.HabitIntervals.Setup(r => r.GetByIdAsync("int-1")).ReturnsAsync(interval);

        var command = new UpdatePublishedHabitCommand
        {
            UserId = "user-1",
            PremadeHabitId = "ph-1",
            HabitName = "Updated Name",
            Description = "Updated Desc",
            IsBadHabit = true,
            IconCode = "0xe002",
            CategoryType = HabitCategoryType.Social,
            HabitInterval = new UpdatePublishedHabitIntervalData
            {
                GoalIntervalType = GoalIntervalType.PerWeek,
                ShowHabitIntervalType = ShowHabitIntervalType.Monthly,
                ShowHabitOnDays = "1010101",
                CompletionGoal = 5.0,
            },
        };

        // Act
        await Mediator.Send(command);

        // Assert

        habit.Name.Should().Be("Updated Name");
        interval.GoalIntervalType.Should().Be(GoalIntervalType.PerWeek);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldThrowForbidden_WhenNotAuthor()
    {
        // Arrange
        var habit = new PremadeHabitBuilder().WithId("ph-1").WithAuthorId("other-user").Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("ph-1")).ReturnsAsync(habit);

        var command = new UpdatePublishedHabitCommand
        {
            UserId = "user-1",
            PremadeHabitId = "ph-1",
            HabitName = "Name",
            Description = "Desc",
            IsBadHabit = false,
            IconCode = "0xe001",
            CategoryType = HabitCategoryType.Fitness,
            HabitInterval = new UpdatePublishedHabitIntervalData
            {
                GoalIntervalType = GoalIntervalType.PerDay,
                ShowHabitIntervalType = ShowHabitIntervalType.Daily,
                ShowHabitOnDays = "1111111",
                CompletionGoal = 1.0,
            },
        };

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(403);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldThrowNotFound_WhenPremadeHabitDoesNotExist()
    {
        // Arrange
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("ph-1")).ReturnsAsync((PremadeHabit?)null);

        var command = new UpdatePublishedHabitCommand
        {
            UserId = "user-1",
            PremadeHabitId = "ph-1",
            HabitName = "Name",
            Description = "Desc",
            IsBadHabit = false,
            IconCode = "0xe001",
            CategoryType = HabitCategoryType.Fitness,
            HabitInterval = new UpdatePublishedHabitIntervalData
            {
                GoalIntervalType = GoalIntervalType.PerDay,
                ShowHabitIntervalType = ShowHabitIntervalType.Daily,
                ShowHabitOnDays = "1111111",
                CompletionGoal = 1.0,
            },
        };

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.PremadeHabitNotFound);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldThrowNotFound_WhenLinkedIntervalDoesNotExist()
    {
        // Arrange
        var habit = new PremadeHabitBuilder()
            .WithId("ph-1")
            .WithAuthorId("user-1")
            .WithIntervalId("int-missing")
            .Build();
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("ph-1")).ReturnsAsync(habit);
        Uow.HabitIntervals.Setup(r => r.GetByIdAsync("int-missing"))
            .ReturnsAsync((HabitInterval?)null);

        var command = new UpdatePublishedHabitCommand
        {
            UserId = "user-1",
            PremadeHabitId = "ph-1",
            HabitName = "Name",
            Description = "Desc",
            IsBadHabit = false,
            IconCode = "0xe001",
            CategoryType = HabitCategoryType.Fitness,
            HabitInterval = new UpdatePublishedHabitIntervalData
            {
                GoalIntervalType = GoalIntervalType.PerDay,
                ShowHabitIntervalType = ShowHabitIntervalType.Daily,
                ShowHabitOnDays = "1111111",
                CompletionGoal = 1.0,
            },
        };

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(404);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.IntervalNotFound);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldUpdateStats_WhenValidStats()
    {
        // Arrange
        var habit = new PremadeHabitBuilder()
            .WithId("ph-1")
            .WithAuthorId("user-1")
            .WithIntervalId("int-1")
            .Build();
        var interval = new HabitIntervalBuilder().WithId("int-1").Build();

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("ph-1")).ReturnsAsync(habit);
        Uow.HabitIntervals.Setup(r => r.GetByIdAsync("int-1")).ReturnsAsync(interval);

        var command = new UpdatePublishedHabitCommand
        {
            UserId = "user-1",
            PremadeHabitId = "ph-1",
            HabitName = "Name",
            Description = "Desc",
            IsBadHabit = false,
            IconCode = "0xe001",
            CategoryType = HabitCategoryType.Fitness,
            StatStrength = 2,
            StatIntelligence = 3,
            HabitInterval = new UpdatePublishedHabitIntervalData
            {
                GoalIntervalType = GoalIntervalType.PerDay,
                ShowHabitIntervalType = ShowHabitIntervalType.Daily,
                ShowHabitOnDays = "1111111",
                CompletionGoal = 1.0,
            },
        };

        // Act
        await Mediator.Send(command);

        // Assert

        habit.StatStrength.Should().Be(2);
        habit.StatIntelligence.Should().Be(3);
    }

    [Fact]
    public async Task ShouldThrowInvalidHabitStats_WhenUpdateExceedsStatLimit()
    {
        // Arrange
        var habit = new PremadeHabitBuilder()
            .WithId("ph-1")
            .WithAuthorId("user-1")
            .WithIntervalId("int-1")
            .Build();
        var interval = new HabitIntervalBuilder().WithId("int-1").Build();

        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        Uow.PremadeHabits.Setup(r => r.GetByIdAsync("ph-1")).ReturnsAsync(habit);
        Uow.HabitIntervals.Setup(r => r.GetByIdAsync("int-1")).ReturnsAsync(interval);

        var command = new UpdatePublishedHabitCommand
        {
            UserId = "user-1",
            PremadeHabitId = "ph-1",
            HabitName = "Name",
            Description = "Desc",
            IsBadHabit = false,
            IconCode = "0xe001",
            CategoryType = HabitCategoryType.Fitness,
            StatStrength = 3,
            StatIntelligence = 3,
            HabitInterval = new UpdatePublishedHabitIntervalData
            {
                GoalIntervalType = GoalIntervalType.PerDay,
                ShowHabitIntervalType = ShowHabitIntervalType.Daily,
                ShowHabitOnDays = "1111111",
                CompletionGoal = 1.0,
            },
        };

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(400);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidHabitStats);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }
}
