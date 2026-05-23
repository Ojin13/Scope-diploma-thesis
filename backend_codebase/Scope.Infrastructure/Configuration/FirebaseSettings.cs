namespace Scope.Infrastructure.Configuration;

public class FirebaseSettings
{
    public const string SectionName = "Firebase";

    // Path to the service account JSON file, used for local dev. Can be
    // absolute or relative to the app base directory.
    public string ServiceAccountPath { get; set; } = string.Empty;

    // Base64 service account JSON, used on Cloud Run. Takes precedence
    // over ServiceAccountPath when set.
    public string ServiceAccountJson { get; set; } = string.Empty;

    public bool HasJsonContent => !string.IsNullOrWhiteSpace(ServiceAccountJson);

    // When true, skips FirebaseApp.Create at startup. Used by integration
    // tests that replace Firebase auth with a test handler. Never set this
    // in production, token verification silently stops working.
    public bool SkipInitialization { get; set; }
}
