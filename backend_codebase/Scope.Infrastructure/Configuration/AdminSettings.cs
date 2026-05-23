namespace Scope.Infrastructure.Configuration;

// Gate for the admin endpoints. The password stands in for Firebase auth.
public class AdminSettings
{
    public const string SectionName = "Admin";

    public string Password { get; set; } = string.Empty;
}
