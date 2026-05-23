namespace Scope.Infrastructure.Configuration;

// Uses the Firebase service account since it lives in the same GCP project.
public class GcsSettings
{
    public const string SectionName = "Gcs";

    public string BucketName { get; set; } = string.Empty;
    public int SignedUrlExpirationMinutes { get; set; } = 60;
    public long MaxFileSizeBytes { get; set; } = 5 * 1024 * 1024;

    public string[] AllowedImageTypes { get; set; } =
    ["image/jpeg", "image/png", "image/webp", "image/heic"];
}
