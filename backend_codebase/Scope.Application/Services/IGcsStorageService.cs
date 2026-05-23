namespace Scope.Application.Services;

public record SignedUrlResult
{
    public required string SignedUrl { get; init; }
    public required string ObjectPath { get; init; }
    public required DateTime ExpiresAt { get; init; }
}

// Handles only the GCS side of signed URL uploads and downloads. Path
// generation stays in the handlers.
public interface IGcsStorageService
{
    Task<SignedUrlResult> GenerateUploadSignedUrlAsync(string objectPath, string contentType);
    Task<SignedUrlResult> GenerateDownloadSignedUrlAsync(string objectPath);
    bool IsAllowedContentType(string contentType);
    long MaxFileSizeBytes { get; }
    string GetFileExtension(string contentType);
    Task<int> DeleteAllInFolderAsync(string folderPath);
    Task DeleteObjectAsync(string objectPath);
    Task UploadAsync(string objectPath, Stream content, string contentType);
}
