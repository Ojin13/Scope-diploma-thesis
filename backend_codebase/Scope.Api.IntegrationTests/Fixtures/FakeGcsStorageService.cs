using System.Collections.Concurrent;
using Scope.Application.Services;

namespace Scope.Api.IntegrationTests.Fixtures;

public sealed class FakeGcsStorageService : IGcsStorageService
{
    public ConcurrentBag<string> DeletedPaths { get; } = new();

    // When true, DeleteObjectAsync throws.
    public bool ThrowOnDelete { get; set; }

    public long MaxFileSizeBytes => 5 * 1024 * 1024;

    public Task<SignedUrlResult> GenerateUploadSignedUrlAsync(
        string objectPath,
        string contentType
    ) =>
        Task.FromResult(
            new SignedUrlResult
            {
                SignedUrl = $"https://fake-gcs.test/upload/{objectPath}",
                ObjectPath = objectPath,
                ExpiresAt = DateTime.UtcNow.AddMinutes(15),
            }
        );

    public Task<SignedUrlResult> GenerateDownloadSignedUrlAsync(string objectPath) =>
        Task.FromResult(
            new SignedUrlResult
            {
                SignedUrl = $"https://fake-gcs.test/download/{objectPath}",
                ObjectPath = objectPath,
                ExpiresAt = DateTime.UtcNow.AddMinutes(15),
            }
        );

    public bool IsAllowedContentType(string contentType) =>
        contentType is "image/jpeg" or "image/png" or "image/webp" or "image/gif";

    public string GetFileExtension(string contentType) =>
        contentType switch
        {
            "image/jpeg" => ".jpg",
            "image/png" => ".png",
            "image/webp" => ".webp",
            "image/gif" => ".gif",
            _ => ".bin",
        };

    public Task<int> DeleteAllInFolderAsync(string folderPath) => Task.FromResult(0);

    public Task DeleteObjectAsync(string objectPath)
    {
        if (ThrowOnDelete)
        {
            throw new InvalidOperationException(
                $"FakeGcsStorageService configured to throw on delete of {objectPath}"
            );
        }
        DeletedPaths.Add(objectPath);
        return Task.CompletedTask;
    }

    public Task UploadAsync(string objectPath, Stream content, string contentType) =>
        Task.CompletedTask;
}
