using System.Net;
using System.Text.Json;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Api.Middleware;

public class GlobalExceptionHandler
{
    private static readonly JsonSerializerOptions ResponseJsonOptions = new()
    {
        PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
    };

    private readonly RequestDelegate _next;
    private readonly ILogger<GlobalExceptionHandler> _logger;

    public GlobalExceptionHandler(RequestDelegate next, ILogger<GlobalExceptionHandler> logger)
    {
        _next = next;
        _logger = logger;
    }

    public async Task InvokeAsync(HttpContext context)
    {
        try
        {
            await _next(context);
        }
        catch (Exception ex)
        {
            await HandleExceptionAsync(context, ex);
        }
    }

    private async Task HandleExceptionAsync(HttpContext context, Exception exception)
    {
        context.Response.ContentType = "application/json";

        var response = exception switch
        {
            BaseException baseEx => new ErrorResponse
            {
                StatusCode = baseEx.StatusCode,
                ErrorCode = baseEx.ErrorCode,
                Message = baseEx.Message,
            },
            _ => new ErrorResponse
            {
                StatusCode = (int)HttpStatusCode.InternalServerError,
                ErrorCode = ErrorCodes.InternalServerError,
                Message = "An unexpected error occurred",
            },
        };

        context.Response.StatusCode = response.StatusCode;

        LogException(exception);

        await context.Response.WriteAsync(JsonSerializer.Serialize(response, ResponseJsonOptions));
    }

    // Log level is keyed on status code: 4xx → Information (queryable, no
    // alert noise), 5xx and unknown exceptions → Error.
    private void LogException(Exception exception)
    {
        if (exception is BaseException baseEx)
        {
            var level = baseEx.StatusCode >= 500 ? LogLevel.Error : LogLevel.Information;
            _logger.Log(
                level,
                exception,
                "Handled {ErrorCode}: {Message}",
                baseEx.ErrorCode,
                baseEx.Message
            );
        }
        else
        {
            _logger.LogError(exception, "Unhandled exception: {Message}", exception.Message);
        }
    }
}

public class ErrorResponse
{
    public int StatusCode { get; set; }
    public required string ErrorCode { get; set; }
    public required string Message { get; set; }
}
