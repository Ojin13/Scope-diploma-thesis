namespace Scope.Domain.Exceptions;

public class AuthenticationException : BaseException
{
    public AuthenticationException(
        string message,
        int statusCode = 401,
        string errorCode = ErrorCodes.AuthenticationError
    )
        : base(message, statusCode, errorCode) { }
}
