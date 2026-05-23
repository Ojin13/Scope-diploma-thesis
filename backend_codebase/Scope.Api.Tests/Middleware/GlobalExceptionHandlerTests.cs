using System.Text.Json;
using FluentAssertions;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.Logging;
using Moq;
using Scope.Api.Middleware;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Api.Tests.Middleware;

public class GlobalExceptionHandlerTests
{
    private readonly Mock<ILogger<GlobalExceptionHandler>> _logger = new();

    [Fact]
    public async Task ShouldPassThrough_WhenNoException()
    {
        // Arrange
        var nextCalled = false;
        var middleware = new GlobalExceptionHandler(
            _ =>
            {
                nextCalled = true;
                return Task.CompletedTask;
            },
            _logger.Object
        );
        var context = new DefaultHttpContext();
        context.Response.Body = new MemoryStream();

        // Act
        await middleware.InvokeAsync(context);

        // Assert
        nextCalled.Should().BeTrue();
        context.Response.StatusCode.Should().Be(200);
    }

    [Fact]
    public async Task ShouldMapBaseException_ToCorrectStatusCodeAndErrorCode()
    {
        // Arrange
        var middleware = new GlobalExceptionHandler(
            _ => throw new HmacException("HMAC signature is invalid", 401, "HMAC_INVALID"),
            _logger.Object
        );
        var context = new DefaultHttpContext();
        context.Response.Body = new MemoryStream();

        // Act
        await middleware.InvokeAsync(context);

        // Assert
        context.Response.StatusCode.Should().Be(401);
        var body = await ReadResponseBody(context);
        body.StatusCode.Should().Be(401);
        body.ErrorCode.Should().Be(ErrorCodes.HmacInvalid);
        body.Message.Should().Be("HMAC signature is invalid");
    }

    [Fact]
    public async Task ShouldMapAppCheckException_ToCorrectResponse()
    {
        // Arrange
        var middleware = new GlobalExceptionHandler(
            _ => throw new AppCheckException("Invalid token", 403, "APP_CHECK_TOKEN_INVALID"),
            _logger.Object
        );
        var context = new DefaultHttpContext();
        context.Response.Body = new MemoryStream();

        // Act
        await middleware.InvokeAsync(context);

        // Assert
        context.Response.StatusCode.Should().Be(403);
        var body = await ReadResponseBody(context);
        body.StatusCode.Should().Be(403);
        body.ErrorCode.Should().Be(ErrorCodes.AppCheckTokenInvalid);
    }

    [Fact]
    public async Task ShouldMapUnknownException_To500InternalServerError()
    {
        // Arrange
        var middleware = new GlobalExceptionHandler(
            _ => throw new InvalidOperationException("Something broke"),
            _logger.Object
        );
        var context = new DefaultHttpContext();
        context.Response.Body = new MemoryStream();

        // Act
        await middleware.InvokeAsync(context);

        // Assert
        context.Response.StatusCode.Should().Be(500);
        var body = await ReadResponseBody(context);
        body.StatusCode.Should().Be(500);
        body.ErrorCode.Should().Be(ErrorCodes.InternalServerError);
        body.Message.Should().Be("An unexpected error occurred");
    }

    [Fact]
    public async Task ShouldNotLeakExceptionDetails_ForUnknownExceptions()
    {
        // Arrange
        var middleware = new GlobalExceptionHandler(
            _ => throw new InvalidOperationException("Sensitive database connection string here"),
            _logger.Object
        );
        var context = new DefaultHttpContext();
        context.Response.Body = new MemoryStream();

        // Act
        await middleware.InvokeAsync(context);

        // Assert
        var body = await ReadResponseBody(context);
        body.Message.Should().NotContain("Sensitive");
        body.Message.Should().Be("An unexpected error occurred");
    }

    [Fact]
    public async Task ShouldSetContentType_ToApplicationJson()
    {
        // Arrange
        var middleware = new GlobalExceptionHandler(
            _ => throw new HmacException("test", 401, "TEST"),
            _logger.Object
        );
        var context = new DefaultHttpContext();
        context.Response.Body = new MemoryStream();

        // Act
        await middleware.InvokeAsync(context);

        // Assert
        context.Response.ContentType.Should().Be("application/json");
    }

    [Fact]
    public async Task ShouldUseCamelCasePropertyNames_InJsonResponse()
    {
        // Arrange
        var middleware = new GlobalExceptionHandler(
            _ => throw new HmacException("test", 401, "TEST_CODE"),
            _logger.Object
        );
        var context = new DefaultHttpContext();
        context.Response.Body = new MemoryStream();

        // Act
        await middleware.InvokeAsync(context);

        // Assert - verify raw JSON has camelCase keys
        context.Response.Body.Position = 0;
        var rawJson = await new StreamReader(context.Response.Body).ReadToEndAsync();
        rawJson.Should().Contain("\"statusCode\"");
        rawJson.Should().Contain("\"errorCode\"");
        rawJson.Should().Contain("\"message\"");
        rawJson.Should().NotContain("\"StatusCode\"");
        rawJson.Should().NotContain("\"ErrorCode\"");
        rawJson.Should().NotContain("\"Message\"");
    }

    #region Helpers

    private static async Task<ErrorResponse> ReadResponseBody(DefaultHttpContext context)
    {
        context.Response.Body.Position = 0;
        var json = await new StreamReader(context.Response.Body).ReadToEndAsync();
        return JsonSerializer.Deserialize<ErrorResponse>(
            json,
            new JsonSerializerOptions { PropertyNamingPolicy = JsonNamingPolicy.CamelCase }
        )!;
    }

    #endregion
}
