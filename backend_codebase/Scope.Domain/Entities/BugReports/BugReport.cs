namespace Scope.Domain.Entities.BugReports;

public class BugReport : BaseModel
{
    public string? UserId { get; set; }
    public required string ContactEmail { get; set; }
    public required string Description { get; set; }
    public string? LogFilename { get; set; }
    public required string AppVersion { get; set; }
    public required string Platform { get; set; }
    public required string OsVersion { get; set; }
    public required string DeviceModel { get; set; }
    public string? ScreenshotFilenames { get; set; }
}
