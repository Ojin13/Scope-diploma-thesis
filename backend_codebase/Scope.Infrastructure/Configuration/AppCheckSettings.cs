namespace Scope.Infrastructure.Configuration;

public class AppCheckSettings
{
    public const string SectionName = "AppCheck";

    public bool Enabled { get; set; } = true;
    public string ProjectId { get; set; } = string.Empty;
    public string HeaderName { get; set; } = "X-Firebase-AppCheck";

    // Package names on Android, bundle ids on iOS. Checked against the
    // token subject claim so tokens from other apps are rejected.
    public List<string> AllowedAppIds { get; set; } = new List<string>();

    public List<string> BypassedRoutes { get; set; } = new List<string> { "/api/v1/health" };
}
