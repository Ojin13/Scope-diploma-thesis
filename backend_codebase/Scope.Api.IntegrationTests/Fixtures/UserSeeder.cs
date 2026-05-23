using Microsoft.Extensions.DependencyInjection;
using Scope.Application.Repositories;
using Scope.Domain.Entities.Users;

namespace Scope.Api.IntegrationTests.Fixtures;

// Creates a minimal User row so handlers that guard against
// ACCOUNT_DELETED (sync, events) don't reject the request. Opt-in - tests
// that exercise the missing-user path skip this.
public static class UserSeeder
{
    public static async Task SeedAsync(
        IServiceProvider services,
        string userId,
        Action<User>? customize = null
    )
    {
        using var scope = services.CreateScope();
        var unitOfWork = scope.ServiceProvider.GetRequiredService<IUnitOfWork>();

        var user = new User
        {
            Id = userId,
            UserName = "tester",
            Email = $"{userId}@test.local",
            IsAnonymous = false,
            EncryptedEncryptionKey = "test-key",
            HmacKey = "test-hmac",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
        customize?.Invoke(user);

        await unitOfWork.Users.AddAsync(user);
        await unitOfWork.CompleteAsync();
    }
}
