using Scope.Application.Handlers.CreateUser;
using Scope.Application.Tests.TestUtilities;
using Scope.Domain;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.UserHandlers.CreateUser;

public class CreateUserCommandHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldCreateUser_WhenEmailIsUnique()
    {
        // Arrange
        var command = new CreateUserCommand
        {
            Id = "user-1",
            UserName = "testuser",
            Email = "test@test.com",
            IsAnonymous = false,
            EncryptedEncryptionKey = "encrypted-key",
            HmacKey = "dGVzdC1obWFjLWtleQ==",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
        Uow.Users.Setup(r => r.ExistsByEmailAsync("test@test.com")).ReturnsAsync(false);

        // Act
        var result = await Mediator.Send(command);

        // Assert
        result.Should().NotBeNull();
        result.UserId.Should().Be("user-1");
        Uow.Users.Verify(r => r.AddAsync(It.Is<User>(u => u.Id == "user-1")), Times.Once);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldThrowDomainException_WhenEmailAlreadyExists()
    {
        // Arrange
        var command = new CreateUserCommand
        {
            Id = "user-1",
            UserName = "testuser",
            Email = "existing@test.com",
            IsAnonymous = false,
            EncryptedEncryptionKey = "encrypted-key",
            HmacKey = "dGVzdC1obWFjLWtleQ==",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
        Uow.Users.Setup(r => r.ExistsByEmailAsync("existing@test.com")).ReturnsAsync(true);

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(409);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.UserAlreadyExists);
        Uow.Users.Verify(r => r.AddAsync(It.IsAny<User>()), Times.Never);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never);
    }

    [Fact]
    public async Task ShouldSetGoldAmountToZero_OnNewUser()
    {
        // Arrange
        var command = new CreateUserCommand
        {
            Id = "user-1",
            UserName = "testuser",
            Email = "test@test.com",
            IsAnonymous = false,
            EncryptedEncryptionKey = "encrypted-key",
            HmacKey = "dGVzdC1obWFjLWtleQ==",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
        Uow.Users.Setup(r => r.ExistsByEmailAsync("test@test.com")).ReturnsAsync(false);

        // Act
        await Mediator.Send(command);

        // Assert
        Uow.Users.Verify(r => r.AddAsync(It.Is<User>(u => u.GoldAmount == 0)), Times.Once);
    }

    [Fact]
    public async Task ShouldSetTimestampsToUtcNow_OnNewUser()
    {
        // Arrange
        var beforeTest = DateTime.UtcNow;
        var command = new CreateUserCommand
        {
            Id = "user-1",
            UserName = "testuser",
            Email = "test@test.com",
            IsAnonymous = false,
            EncryptedEncryptionKey = "encrypted-key",
            HmacKey = "dGVzdC1obWFjLWtleQ==",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
        Uow.Users.Setup(r => r.ExistsByEmailAsync("test@test.com")).ReturnsAsync(false);

        // Act
        await Mediator.Send(command);

        // Assert - handler overrides timestamps with UtcNow
        Uow.Users.Verify(
            r =>
                r.AddAsync(
                    It.Is<User>(u =>
                        u.CreatedAt >= beforeTest
                        && u.UpdatedAt >= beforeTest
                        && u.IsDeleted == false
                    )
                ),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldPersistGenderAndBirthYear_WhenProvided()
    {
        // Arrange
        var command = new CreateUserCommand
        {
            Id = "user-1",
            UserName = "testuser",
            Email = "test@test.com",
            IsAnonymous = false,
            EncryptedEncryptionKey = "encrypted-key",
            HmacKey = "dGVzdC1obWFjLWtleQ==",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
            Gender = OnboardingGender.Female,
            BirthYear = 1995,
        };
        Uow.Users.Setup(r => r.ExistsByEmailAsync("test@test.com")).ReturnsAsync(false);

        // Act
        await Mediator.Send(command);

        // Assert
        Uow.Users.Verify(
            r =>
                r.AddAsync(
                    It.Is<User>(u => u.Gender == OnboardingGender.Female && u.BirthYear == 1995)
                ),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldThrowInvalidRequest_WhenBirthYearIsInTheFuture()
    {
        // Arrange
        var command = new CreateUserCommand
        {
            Id = "user-1",
            UserName = "testuser",
            Email = "test@test.com",
            IsAnonymous = false,
            EncryptedEncryptionKey = "encrypted-key",
            HmacKey = "dGVzdC1obWFjLWtleQ==",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
            BirthYear = DateTime.UtcNow.Year + 1,
        };
        Uow.Users.Setup(r => r.ExistsByEmailAsync("test@test.com")).ReturnsAsync(false);

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(400);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidRequest);
        Uow.Users.Verify(r => r.AddAsync(It.IsAny<User>()), Times.Never);
    }

    [Fact]
    public async Task ShouldThrowInvalidRequest_WhenBirthYearMakesUserOlderThan150()
    {
        // Arrange
        var command = new CreateUserCommand
        {
            Id = "user-1",
            UserName = "testuser",
            Email = "test@test.com",
            IsAnonymous = false,
            EncryptedEncryptionKey = "encrypted-key",
            HmacKey = "dGVzdC1obWFjLWtleQ==",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
            BirthYear = DateTime.UtcNow.Year - 151,
        };
        Uow.Users.Setup(r => r.ExistsByEmailAsync("test@test.com")).ReturnsAsync(false);

        // Act
        var act = async () => await Mediator.Send(command);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(400);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.InvalidRequest);
        Uow.Users.Verify(r => r.AddAsync(It.IsAny<User>()), Times.Never);
    }

    [Fact]
    public async Task ShouldAcceptBirthYear_AtBoundary_CurrentYear()
    {
        // Arrange - current year is the upper bound (inclusive)
        var command = new CreateUserCommand
        {
            Id = "user-1",
            UserName = "testuser",
            Email = "test@test.com",
            IsAnonymous = false,
            EncryptedEncryptionKey = "encrypted-key",
            HmacKey = "dGVzdC1obWFjLWtleQ==",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
            BirthYear = DateTime.UtcNow.Year,
        };
        Uow.Users.Setup(r => r.ExistsByEmailAsync("test@test.com")).ReturnsAsync(false);

        // Act
        var result = await Mediator.Send(command);

        // Assert
        result.UserId.Should().Be("user-1");
    }

    [Fact]
    public async Task ShouldAcceptNullBirthYear()
    {
        // Arrange - null is allowed (user skipped onboarding step)
        var command = new CreateUserCommand
        {
            Id = "user-1",
            UserName = "testuser",
            Email = "test@test.com",
            IsAnonymous = false,
            EncryptedEncryptionKey = "encrypted-key",
            HmacKey = "dGVzdC1obWFjLWtleQ==",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
            BirthYear = null,
        };
        Uow.Users.Setup(r => r.ExistsByEmailAsync("test@test.com")).ReturnsAsync(false);

        // Act
        var result = await Mediator.Send(command);

        // Assert
        result.UserId.Should().Be("user-1");
    }
}
