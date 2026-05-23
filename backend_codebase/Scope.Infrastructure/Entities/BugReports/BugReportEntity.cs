using System.ComponentModel.DataAnnotations;

namespace Scope.Infrastructure.Entities.BugReports;

public class BugReportEntity : BaseEntity
{
    // UserId has no FK because anon users that are not in the db yet
    // can also submit bug reports ...
    public string? UserId { get; set; }

    [MaxLength(512)]
    public required string ContactEmail { get; set; }

    public required string Description { get; set; }

    [MaxLength(256)]
    public string? LogFilename { get; set; }

    [MaxLength(64)]
    public required string AppVersion { get; set; }

    [MaxLength(32)]
    public required string Platform { get; set; }

    [MaxLength(64)]
    public required string OsVersion { get; set; }

    [MaxLength(256)]
    public required string DeviceModel { get; set; }

    public string? ScreenshotFilenames { get; set; }
}
