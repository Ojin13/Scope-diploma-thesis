namespace Scope.Domain.Exceptions;

public class DomainException : BaseException
{
    public DomainException(
        string message,
        int statusCode = 400,
        string errorCode = ErrorCodes.Error
    )
        : base(message, statusCode, errorCode) { }
}
