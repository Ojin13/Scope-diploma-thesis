namespace Scope.Infrastructure.Configuration;

public class JournalAiSettings
{
    public const string SectionName = "JournalAi";

    public bool Enabled { get; set; } = true;
    public string ApiKey { get; set; } = string.Empty;
    public string Model { get; set; } = "gemini-2.5-flash-lite";
    public float Temperature { get; set; } = 0.1f;
    public int MaxOutputTokens { get; set; } = 256;
    public int TimeoutSeconds { get; set; } = 30;
    public int MaxRequestsPerMinutePerUser { get; set; } = 20;
}
