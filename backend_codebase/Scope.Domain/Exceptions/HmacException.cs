namespace Scope.Domain.Exceptions;

public class HmacException : BaseException
{
    public HmacException(
        string message,
        int statusCode = 401,
        string errorCode = ErrorCodes.HmacFailed
    )
        : base(message, statusCode, errorCode) { }
}
