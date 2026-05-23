using Microsoft.Extensions.Logging;
using Scope.Application.Handlers.SyncChanges.Services;
using Scope.Application.Repositories;
using Scope.Application.Repositories.Checklist;
using Scope.Application.Repositories.Users;
using Scope.Domain.Entities.Checklist;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Tests.Handlers.SyncHandlers.SyncChanges.Services;

// Covers the three branches in MaybeHealAsync: flag already true, count
// below threshold, count at or above threshold. The integration suite
// covers the end to end path, these tests cover the unit edges.
public class ChecklistSelfHealerTests
{
    private readonly Mock<IUnitOfWork> _unitOfWork = new();
    private readonly Mock<IUserRepository> _users = new();
    private readonly Mock<IChecklistItemRepository> _checklistItems = new();

    private readonly ChecklistSelfHealer _sut;

    public ChecklistSelfHealerTests()
    {
        _unitOfWork.Setup(u => u.Users).Returns(_users.Object);
        _unitOfWork.Setup(u => u.ChecklistItems).Returns(_checklistItems.Object);
        _sut = new ChecklistSelfHealer(_unitOfWork.Object, Mock.Of<ILogger<ChecklistSelfHealer>>());
    }

    [Fact]
    public async Task ReturnsNoSelfHeal_WhenFlagAlreadyTrue()
    {
        var user = NewUser(hasCompletedChecklist: true);
        _users.Setup(r => r.GetByIdAsync(user.Id)).ReturnsAsync(user);

        var result = await _sut.MaybeHealAsync(user.Id, CancellationToken.None);

        result.SelfHealed.Should().BeFalse();
        result.User.Should().Be(user);
        // Skip the count query entirely when flag is true - avoids a
        // roundtrip per sync for users who have already completed.
        _checklistItems.Verify(
            r =>
                r.CountDistinctCompletedTypesAsync(
                    It.IsAny<string>(),
                    It.IsAny<CancellationToken>()
                ),
            Times.Never
        );
        _users.Verify(r => r.UpdateRangeAsync(It.IsAny<IEnumerable<User>>()), Times.Never);
    }

    [Fact]
    public async Task ReturnsNoSelfHeal_WhenNotAllChecklistTypesCompleted()
    {
        var user = NewUser(hasCompletedChecklist: false);
        _users.Setup(r => r.GetByIdAsync(user.Id)).ReturnsAsync(user);
        var totalTypes = Enum.GetValues<ChecklistItemType>().Length;
        _checklistItems
            .Setup(r => r.CountDistinctCompletedTypesAsync(user.Id, It.IsAny<CancellationToken>()))
            .ReturnsAsync(totalTypes - 1);

        var result = await _sut.MaybeHealAsync(user.Id, CancellationToken.None);

        result.SelfHealed.Should().BeFalse();
        user.HasCompletedChecklist.Should().BeFalse();
        _users.Verify(r => r.UpdateRangeAsync(It.IsAny<IEnumerable<User>>()), Times.Never);
    }

    [Fact]
    public async Task FlipsFlagAndPersists_WhenAllChecklistTypesCompleted()
    {
        var user = NewUser(hasCompletedChecklist: false);
        _users.Setup(r => r.GetByIdAsync(user.Id)).ReturnsAsync(user);
        var totalTypes = Enum.GetValues<ChecklistItemType>().Length;
        _checklistItems
            .Setup(r => r.CountDistinctCompletedTypesAsync(user.Id, It.IsAny<CancellationToken>()))
            .ReturnsAsync(totalTypes);

        var result = await _sut.MaybeHealAsync(user.Id, CancellationToken.None);

        result.SelfHealed.Should().BeTrue();
        result.User.Should().Be(user);
        user.HasCompletedChecklist.Should().BeTrue();
        _users.Verify(
            r => r.UpdateRangeAsync(It.Is<IEnumerable<User>>(users => users.Single() == user)),
            Times.Once
        );
    }

    [Fact]
    public async Task ReturnsNoSelfHeal_WhenUserMissing()
    {
        _users.Setup(r => r.GetByIdAsync(It.IsAny<string>())).ReturnsAsync((User?)null);

        var result = await _sut.MaybeHealAsync("ghost", CancellationToken.None);

        result.SelfHealed.Should().BeFalse();
        result.User.Should().BeNull();
    }

    private static User NewUser(bool hasCompletedChecklist) =>
        new()
        {
            Id = Guid.NewGuid().ToString(),
            UserName = "t",
            Email = "t@t",
            IsAnonymous = false,
            EncryptedEncryptionKey = "k",
            HmacKey = "h",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
            HasCompletedChecklist = hasCompletedChecklist,
        };
}
