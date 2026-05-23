namespace Scope.Application.Services;

public interface IAppCheckService
{
    Task<bool> ValidateTokenAsync(string token);
}
