using FluentAssertions;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using Moq;
using Scope.Api.Middleware;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;
using Scope.Infrastructure.Configuration;

namespace Scope.Api.Tests.Middleware;

public class AppCheckMiddlewareTests
{
    private readonly Mock<ILogger<AppCheckMiddleware>> _logger = new();
    private readonly Mock<IAppCheckService> _appCheckService = new();

    private const string DefaultHeaderName = "X-Firebase-AppCheck";
    private const string ValidToken = "valid-app-check-token";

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
        var context = new DefaultHttpContext();
        context.Request.Path = "/api/v1/tasks";

        // Act
        await middleware.InvokeAsync(context, _appCheckService.Object);

        // Assert
        nextCalled.Should().BeTrue();
        _appCheckService.Verify(s => s.ValidateTokenAsync(It.IsAny<string>()), Times.Never);
    }

    [Fact]
    public async Task ShouldSkip_WhenRouteIsBypassed()
    {
        // Arrange
        var nextCalled = false;
        var middleware = CreateMiddleware(
            bypassedRoutes: ["/api/v1/health"],
            next: _ =>
            {
                nextCalled = true;
                return Task.CompletedTask;
            }
        );
        var context = new DefaultHttpContext();
        context.Request.Path = "/api/v1/health";

        // Act
        await middleware.InvokeAsync(context, _appCheckService.Object);

        // Assert
        nextCalled.Should().BeTrue();
        _appCheckService.Verify(s => s.ValidateTokenAsync(It.IsAny<string>()), Times.Never);
    }

    [Fact]
    public async Task ShouldSkip_WhenBypassedRouteMatchesPrefix()
    {
        // Arrange
        var nextCalled = false;
        var middleware = CreateMiddleware(
            bypassedRoutes: ["/api/v1/health"],
            next: _ =>
            {
                nextCalled = true;
                return Task.CompletedTask;
            }
        );
        var context = new DefaultHttpContext();
        context.Request.Path = "/api/v1/health/deep";

        // Act
        await middleware.InvokeAsync(context, _appCheckService.Object);

        // Assert
        nextCalled.Should().BeTrue();
    }

    #endregion

    #region Missing / empty token

    [Fact]
    public async Task ShouldThrow_WhenTokenHeaderMissing()
    {
        // Arrange
        var middleware = CreateMiddleware();
        var context = new DefaultHttpContext();
        context.Request.Path = "/api/v1/tasks";

        // Act
        var act = () => middleware.InvokeAsync(context, _appCheckService.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<AppCheckException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AppCheckTokenMissing);
        ex.Which.StatusCode.Should().Be(403);
    }

    [Fact]
    public async Task ShouldThrow_WhenTokenHeaderIsEmpty()
    {
        // Arrange
        var middleware = CreateMiddleware();
        var context = new DefaultHttpContext();
        context.Request.Path = "/api/v1/tasks";
        context.Request.Headers[DefaultHeaderName] = "";

        // Act
        var act = () => middleware.InvokeAsync(context, _appCheckService.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<AppCheckException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AppCheckTokenEmpty);
    }

    [Fact]
    public async Task ShouldThrow_WhenTokenHeaderIsWhitespace()
    {
        // Arrange
        var middleware = CreateMiddleware();
        var context = new DefaultHttpContext();
        context.Request.Path = "/api/v1/tasks";
        context.Request.Headers[DefaultHeaderName] = "   ";

        // Act
        var act = () => middleware.InvokeAsync(context, _appCheckService.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<AppCheckException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AppCheckTokenEmpty);
    }

    #endregion

    #region Token validation

    [Fact]
    public async Task ShouldThrow_WhenTokenIsInvalid()
    {
        // Arrange
        var middleware = CreateMiddleware();
        var context = new DefaultHttpContext();
        context.Request.Path = "/api/v1/tasks";
        context.Request.Headers[DefaultHeaderName] = "invalid-token";
        _appCheckService.Setup(s => s.ValidateTokenAsync("invalid-token")).ReturnsAsync(false);

        // Act
        var act = () => middleware.InvokeAsync(context, _appCheckService.Object);

        // Assert
        var ex = await act.Should().ThrowAsync<AppCheckException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AppCheckTokenInvalid);
        ex.Which.StatusCode.Should().Be(403);
    }

    [Fact]
    public async Task ShouldPassThrough_WhenTokenIsValid()
    {
        // Arrange
        var nextCalled = false;
        var middleware = CreateMiddleware(next: _ =>
        {
            nextCalled = true;
            return Task.CompletedTask;
        });
        var context = new DefaultHttpContext();
        context.Request.Path = "/api/v1/tasks";
        context.Request.Headers[DefaultHeaderName] = ValidToken;
        _appCheckService.Setup(s => s.ValidateTokenAsync(ValidToken)).ReturnsAsync(true);

        // Act
        await middleware.InvokeAsync(context, _appCheckService.Object);

        // Assert
        nextCalled.Should().BeTrue();
    }

    #endregion

    #region Custom header name

    [Fact]
    public async Task ShouldUseCustomHeaderName()
    {
        // Arrange
        const string customHeader = "X-Custom-AppCheck";
        var nextCalled = false;
        var middleware = CreateMiddleware(
            headerName: customHeader,
            next: _ =>
            {
                nextCalled = true;
                return Task.CompletedTask;
            }
        );
        var context = new DefaultHttpContext();
        context.Request.Path = "/api/v1/tasks";
        context.Request.Headers[customHeader] = ValidToken;
        _appCheckService.Setup(s => s.ValidateTokenAsync(ValidToken)).ReturnsAsync(true);

        // Act
        await middleware.InvokeAsync(context, _appCheckService.Object);

        // Assert
        nextCalled.Should().BeTrue();
    }

    #endregion

    #region Helpers

    private AppCheckMiddleware CreateMiddleware(
        bool enabled = true,
        string headerName = DefaultHeaderName,
        List<string>? bypassedRoutes = null,
        RequestDelegate? next = null
    )
    {
        var settings = new AppCheckSettings
        {
            Enabled = enabled,
            HeaderName = headerName,
            BypassedRoutes = bypassedRoutes ?? [],
        };

        return new AppCheckMiddleware(
            next ?? (_ => Task.CompletedTask),
            _logger.Object,
            Options.Create(settings)
        );
    }

    #endregion
}
