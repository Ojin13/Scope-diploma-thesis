namespace Scope.Domain.Exceptions;

public class AppCheckException : BaseException
{
    public AppCheckException(
        string message,
        int statusCode = 403,
        string errorCode = ErrorCodes.AppCheckFailed
    )
        : base(message, statusCode, errorCode) { }
}
