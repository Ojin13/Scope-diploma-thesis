using System.Security.Claims;
using System.Security.Cryptography;
using System.Text;
using FluentAssertions;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using Moq;
using Scope.Api.Middleware;
using Scope.Application.Repositories;
using Scope.Application.Repositories.Users;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;
using Scope.Infrastructure.Configuration;

namespace Scope.Api.Tests.Middleware;

public class HmacValidationMiddlewareTests
{
    private readonly Mock<ILogger<HmacValidationMiddleware>> _logger = new();
    private readonly Mock<ICurrentUserService> _currentUserService = new();
    private readonly Mock<IUnitOfWork> _unitOfWork = new();
    private readonly Mock<IUserRepository> _userRepository = new();

    // A fixed 256 bit key so the test signatures are deterministic.
    private static readonly byte[] TestKeyBytes = Enumerable
        .Range(0, 32)
        .Select(i => (byte)i)
        .ToArray();
    private static readonly string TestKeyBase64 = Convert.ToBase64String(TestKeyBytes);

    private const string TestUserId = "user-1";
    private const string TestPath = "/api/v1/tasks";

    public HmacValidationMiddlewareTests()
    {
        _unitOfWork.Setup(u => u.Users).Returns(_userRepository.Object);
    }

    #region Skip paths

    [Fact]
    public async Task ShouldSkip_WhenDisabled()
    {
        // Arrange
        var nextCalled = false;
        var middleware = CreateMiddleware(
            enabled: false,
            next: _ =>
            {
                nextCalled = true;
                return Task.CompletedTask;
            }
        );
        var context = CreateAuthenticatedContext(TestPath);

        // Act
        await middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        nextCalled.Should().BeTrue();
    }

    [Fact]
    public async Task ShouldSkip_WhenRouteIsBypassed()
    {
        // Arrange
        var nextCalled = false;
        var middleware = CreateMiddleware(
            bypassedRoutes: ["/api/v1/users/hmac-key"],
            next: _ =>
            {
                nextCalled = true;
                return Task.CompletedTask;
            }
        );
        var context = CreateAuthenticatedContext("/api/v1/users/hmac-key");

        // Act
        await middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        nextCalled.Should().BeTrue();
    }

    [Fact]
    public async Task ShouldSkip_WhenBypassedRouteMatchesPrefix()
    {
        // Arrange
        var nextCalled = false;
        var middleware = CreateMiddleware(
            bypassedRoutes: ["/api/v1/key-transfer"],
            next: _ =>
            {
                nextCalled = true;
                return Task.CompletedTask;
            }
        );
        var context = CreateAuthenticatedContext("/api/v1/key-transfer/create");

        // Act
        await middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        nextCalled.Should().BeTrue();
    }

    [Fact]
    public async Task ShouldSkip_WhenUnauthenticated()
    {
        // Arrange
        var nextCalled = false;
        var middleware = CreateMiddleware(next: _ =>
        {
            nextCalled = true;
            return Task.CompletedTask;
        });
        var context = new DefaultHttpContext();
        context.Request.Path = TestPath;

        // Act
        await middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        nextCalled.Should().BeTrue();
    }

    #endregion

    #region Missing headers

    [Fact]
    public async Task ShouldThrow_WhenTimestampHeaderMissing()
    {
        // Arrange
        var middleware = CreateMiddleware();
        var context = CreateAuthenticatedContext(TestPath);
        // No X-Timestamp or X-HMAC headers

        // Act
        var act = () =>
            middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<HmacException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.HmacMissing);
        ex.Which.StatusCode.Should().Be(401);
    }

    [Fact]
    public async Task ShouldThrow_WhenHmacHeaderMissing()
    {
        // Arrange
        var middleware = CreateMiddleware();
        var context = CreateAuthenticatedContext(TestPath);
        context.Request.Headers["X-Timestamp"] = CurrentTimestamp().ToString();
        // No X-HMAC header

        // Act
        var act = () =>
            middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<HmacException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.HmacMissing);
        ex.Which.StatusCode.Should().Be(401);
    }

    #endregion

    #region Timestamp validation

    [Fact]
    public async Task ShouldThrow_WhenTimestampIsNotNumeric()
    {
        // Arrange
        var middleware = CreateMiddleware();
        var context = CreateAuthenticatedContext(TestPath);
        context.Request.Headers["X-Timestamp"] = "not-a-number";
        context.Request.Headers["X-HMAC"] = "somehash";

        // Act
        var act = () =>
            middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<HmacException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.HmacTimestampInvalid);
    }

    [Fact]
    public async Task ShouldThrow_WhenTimestampExpired()
    {
        // Arrange
        var middleware = CreateMiddleware(toleranceSeconds: 300);
        var context = CreateAuthenticatedContext(TestPath);
        var expiredTimestamp = DateTimeOffset.UtcNow.ToUnixTimeSeconds() - 600; // 10 min ago
        context.Request.Headers["X-Timestamp"] = expiredTimestamp.ToString();
        context.Request.Headers["X-HMAC"] = "somehash";

        // Act
        var act = () =>
            middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<HmacException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.HmacTimestampExpired);
    }

    [Fact]
    public async Task ShouldThrow_WhenTimestampIsInFutureBeyondTolerance()
    {
        // Arrange
        var middleware = CreateMiddleware(toleranceSeconds: 300);
        var context = CreateAuthenticatedContext(TestPath);
        var futureTimestamp = DateTimeOffset.UtcNow.ToUnixTimeSeconds() + 600; // 10 min from now
        context.Request.Headers["X-Timestamp"] = futureTimestamp.ToString();
        context.Request.Headers["X-HMAC"] = "somehash";

        // Act
        var act = () =>
            middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<HmacException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.HmacTimestampExpired);
    }

    #endregion

    #region Body size guard

    [Fact]
    public async Task ShouldThrow_WhenBodyTooLarge()
    {
        // Arrange
        var middleware = CreateMiddleware();
        var context = CreateAuthenticatedContext(TestPath);
        var timestamp = CurrentTimestamp();
        context.Request.Headers["X-Timestamp"] = timestamp.ToString();
        context.Request.Headers["X-HMAC"] = "somehash";
        context.Request.ContentLength = 11 * 1024 * 1024; // 11 MB, exceeds 10 MB limit

        // Act
        var act = () =>
            middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<HmacException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.HmacBodyTooLarge);
        ex.Which.StatusCode.Should().Be(413);
    }

    #endregion

    #region User / HMAC key lookup

    [Fact]
    public async Task ShouldThrow_WhenUserIdClaimIsEmpty()
    {
        // Arrange
        var middleware = CreateMiddleware();
        var context = CreateSignedContext(TestPath, "GET");
        _currentUserService.Setup(s => s.UserId).Returns(string.Empty);

        // Act
        var act = () =>
            middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<HmacException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.HmacUserNotFound);
    }

    [Fact]
    public async Task ShouldThrowAccountDeleted_WhenUserNotFoundInDatabase()
    {
        // User record was deleted on another device. Middleware surfaces
        // 409 ACCOUNT_DELETED (distinct from 401 HMAC_KEY_NOT_FOUND, which
        // is for "user exists but has no key") so the client can sign out.
        var middleware = CreateMiddleware();
        var context = CreateSignedContext(TestPath, "GET");
        SetupUser();

        // Act
        var act = () =>
            middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.StatusCode.Should().Be(409);
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AccountDeleted);
    }

    [Fact]
    public async Task ShouldThrow_WhenUserHmacKeyIsEmpty()
    {
        // Arrange
        var middleware = CreateMiddleware();
        var context = CreateSignedContext(TestPath, "GET");
        SetupUser(hmacKey: "");

        // Act
        var act = () =>
            middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<HmacException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.HmacKeyNotFound);
    }

    #endregion

    #region Signature validation

    [Fact]
    public async Task ShouldThrow_WhenSignatureMismatch()
    {
        // Arrange
        var middleware = CreateMiddleware();
        var context = CreateSignedContext(TestPath, "GET");
        SetupUser(hmacKey: TestKeyBase64);
        // Override with a wrong HMAC
        context.Request.Headers["X-HMAC"] =
            "0000000000000000000000000000000000000000000000000000000000000000";

        // Act
        var act = () =>
            middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<HmacException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.HmacInvalid);
    }

    [Fact]
    public async Task ShouldPassThrough_WhenSignatureIsValid_GetRequest()
    {
        // Arrange
        var nextCalled = false;
        var middleware = CreateMiddleware(next: _ =>
        {
            nextCalled = true;
            return Task.CompletedTask;
        });
        var context = CreateSignedContext(TestPath, "GET");
        SetupUser(hmacKey: TestKeyBase64);

        // Act
        await middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        nextCalled.Should().BeTrue();
    }

    [Fact]
    public async Task ShouldPassThrough_WhenSignatureIsValid_PostWithBody()
    {
        // Arrange
        var nextCalled = false;
        var middleware = CreateMiddleware(next: _ =>
        {
            nextCalled = true;
            return Task.CompletedTask;
        });
        var body = """{"name":"Test Task","description":"A test"}""";
        var context = CreateSignedContext(TestPath, "POST", body: body);
        SetupUser(hmacKey: TestKeyBase64);

        // Act
        await middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        nextCalled.Should().BeTrue();
    }

    [Fact]
    public async Task ShouldPassThrough_WhenSignatureIsValid_WithQueryString()
    {
        // Arrange
        var nextCalled = false;
        var middleware = CreateMiddleware(next: _ =>
        {
            nextCalled = true;
            return Task.CompletedTask;
        });
        var context = CreateSignedContext(
            "/api/v1/users/search",
            "GET",
            queryString: "?query=test"
        );
        SetupUser(hmacKey: TestKeyBase64);

        // Act
        await middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert
        nextCalled.Should().BeTrue();
    }

    [Fact]
    public async Task ShouldRewindBodyStream_AfterValidation()
    {
        // Arrange
        var body = """{"key":"value"}""";
        var middleware = CreateMiddleware();
        var context = CreateSignedContext(TestPath, "POST", body: body);
        SetupUser(hmacKey: TestKeyBase64);

        // Act
        await middleware.InvokeAsync(context, _currentUserService.Object, _unitOfWork.Object);

        // Assert - body stream should be rewound for the controller to read
        context.Request.Body.Position.Should().Be(0);
        using var reader = new StreamReader(context.Request.Body);
        var bodyAfter = await reader.ReadToEndAsync();
        bodyAfter.Should().Be(body);
    }

    #endregion

    #region Helpers

    private HmacValidationMiddleware CreateMiddleware(
        bool enabled = true,
        int toleranceSeconds = 300,
        List<string>? bypassedRoutes = null,
        RequestDelegate? next = null
    )
    {
        var settings = new HmacSettings
        {
            Enabled = enabled,
            TimestampToleranceSeconds = toleranceSeconds,
            BypassedRoutes = bypassedRoutes ?? [],
        };

        return new HmacValidationMiddleware(
            next ?? (_ => Task.CompletedTask),
            _logger.Object,
            Options.Create(settings)
        );
    }

    // Authenticated HttpContext with no HMAC headers.
    private static DefaultHttpContext CreateAuthenticatedContext(string path)
    {
        var context = new DefaultHttpContext();
        context.Request.Path = path;
        context.Request.Method = "GET";

        var identity = new ClaimsIdentity(
            [new Claim(ClaimTypes.NameIdentifier, TestUserId)],
            "TestScheme"
        );
        context.User = new ClaimsPrincipal(identity);

        return context;
    }

    // Authenticated HttpContext with a valid HMAC signature built from
    // the given parameters using TestKeyBytes.
    private DefaultHttpContext CreateSignedContext(
        string path,
        string method,
        string? body = null,
        string? queryString = null
    )
    {
        var context = CreateAuthenticatedContext(path);
        context.Request.Method = method;

        if (queryString != null)
        {
            context.Request.QueryString = new QueryString(queryString);
        }

        var timestamp = CurrentTimestamp();
        context.Request.Headers["X-Timestamp"] = timestamp.ToString();

        var bodyString = body ?? "";
        if (!string.IsNullOrEmpty(bodyString))
        {
            var bodyBytes = Encoding.UTF8.GetBytes(bodyString);
            context.Request.Body = new MemoryStream(bodyBytes);
            context.Request.ContentLength = bodyBytes.Length;
            context.Request.ContentType = "application/json";
        }

        // Compute valid HMAC matching the middleware's algorithm
        var signingPath = path + (queryString ?? "");
        var payload = $"{method.ToUpperInvariant()}\n{signingPath}\n{timestamp}\n{bodyString}";
        var hmac = ComputeHmac(payload);
        context.Request.Headers["X-HMAC"] = hmac;

        _currentUserService.Setup(s => s.UserId).Returns(TestUserId);

        return context;
    }

    private static string ComputeHmac(string payload)
    {
        var payloadBytes = Encoding.UTF8.GetBytes(payload);
        var hash = HMACSHA256.HashData(TestKeyBytes, payloadBytes);
        return Convert.ToHexString(hash).ToLowerInvariant();
    }

    private static long CurrentTimestamp() => DateTimeOffset.UtcNow.ToUnixTimeSeconds();

    private void SetupUser(Domain.Entities.Users.User? user = null, string? hmacKey = null)
    {
        if (user == null && hmacKey != null)
        {
            user = new Domain.Entities.Users.User
            {
                Id = TestUserId,
                UserName = "testuser",
                Email = "test@example.com",
                IsAnonymous = false,
                EncryptedEncryptionKey = "enc-key",
                HmacKey = hmacKey,
                GoldAmount = 0,
                CreatedAt = DateTime.UtcNow,
                UpdatedAt = DateTime.UtcNow,
                IsDeleted = false,
            };
        }

        _userRepository.Setup(r => r.GetByIdAsync(TestUserId)).ReturnsAsync(user);
    }

    #endregion
}
