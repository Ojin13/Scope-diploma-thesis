using System.Text;
using Google.Apis.Auth.OAuth2;
using Google.Cloud.Storage.V1;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using Scope.Application.Services;
using Scope.Infrastructure.Configuration;

namespace Scope.Infrastructure.Services;

// Uses signed URLs so the client can upload and download directly to GCS.
// Handles only the GCS side, path generation is up to the handlers.
public class GcsStorageService : IGcsStorageService
{
    private readonly UrlSigner _urlSigner;
    private readonly StorageClient _storageClient;
    private readonly GcsSettings _settings;
    private readonly HashSet<string> _allowedContentTypes;
    private readonly ILogger<GcsStorageService> _logger;

    public GcsStorageService(
        IOptions<GcsSettings> gcsSettings,
        IOptions<FirebaseSettings> firebaseSettings,
        ILogger<GcsStorageService> logger
    )
    {
        _settings = gcsSettings.Value;
        _allowedContentTypes = new HashSet<string>(
            _settings.AllowedImageTypes,
            StringComparer.OrdinalIgnoreCase
        );

        var firebase = firebaseSettings.Value;
        GoogleCredential credential;

        if (firebase.HasJsonContent)
        {
            // Production, decode Base64 and parse the JSON.
            var json = Encoding.UTF8.GetString(
                Convert.FromBase64String(firebase.ServiceAccountJson)
            );
            credential = GoogleCredential.FromJson(json);
        }
        else
        {
            // Local dev, load from a file path.
            string serviceAccountPath = Path.IsPathRooted(firebase.ServiceAccountPath)
                ? firebase.ServiceAccountPath
                : Path.Combine(AppDomain.CurrentDomain.BaseDirectory, firebase.ServiceAccountPath);

            if (!File.Exists(serviceAccountPath))
            {
                throw new FileNotFoundException(
                    $"Firebase service account file not found at: {serviceAccountPath}"
                );
            }

            credential = GoogleCredential.FromFile(serviceAccountPath);
        }

        // Create URL signer from service account
        var serviceAccountCredential = credential.UnderlyingCredential as ServiceAccountCredential;

        if (serviceAccountCredential == null)
        {
            throw new InvalidOperationException(
                "Service account credential must be a ServiceAccountCredential for URL signing"
            );
        }

        _urlSigner = UrlSigner.FromCredential(serviceAccountCredential);
        _storageClient = StorageClient.Create(credential);
        _logger = logger;
    }

    public long MaxFileSizeBytes => _settings.MaxFileSizeBytes;

    public bool IsAllowedContentType(string contentType)
    {
        return _allowedContentTypes.Contains(contentType);
    }

    public string GetFileExtension(string contentType)
    {
        return ImageContentTypes.ContentTypeToExtension.TryGetValue(contentType, out var ext)
            ? ext
            : ".jpg";
    }

    public Task<SignedUrlResult> GenerateUploadSignedUrlAsync(string objectPath, string contentType)
    {
        var expiration = TimeSpan.FromMinutes(_settings.SignedUrlExpirationMinutes);
        var expiresAt = DateTime.UtcNow.Add(expiration);

        // Create request template with content type header for PUT request
        var requestTemplate = UrlSigner
            .RequestTemplate.FromBucket(_settings.BucketName)
            .WithObjectName(objectPath)
            .WithHttpMethod(HttpMethod.Put)
            .WithContentHeaders(
                new Dictionary<string, IEnumerable<string>>
                {
                    ["Content-Type"] = new[] { contentType },
                }
            );

        var options = UrlSigner.Options.FromDuration(expiration);

        // Generate signed URL for PUT request (upload)
        var signedUrl = _urlSigner.Sign(requestTemplate, options);

        return Task.FromResult(
            new SignedUrlResult
            {
                SignedUrl = signedUrl,
                ObjectPath = objectPath,
                ExpiresAt = expiresAt,
            }
        );
    }

    public Task<SignedUrlResult> GenerateDownloadSignedUrlAsync(string objectPath)
    {
        var expiration = TimeSpan.FromMinutes(_settings.SignedUrlExpirationMinutes);
        var expiresAt = DateTime.UtcNow.Add(expiration);

        // Create request template for GET request
        var requestTemplate = UrlSigner
            .RequestTemplate.FromBucket(_settings.BucketName)
            .WithObjectName(objectPath)
            .WithHttpMethod(HttpMethod.Get);

        var options = UrlSigner.Options.FromDuration(expiration);

        // Generate signed URL for GET request (download)
        var signedUrl = _urlSigner.Sign(requestTemplate, options);

        return Task.FromResult(
            new SignedUrlResult
            {
                SignedUrl = signedUrl,
                ObjectPath = objectPath,
                ExpiresAt = expiresAt,
            }
        );
    }

    public async Task<int> DeleteAllInFolderAsync(string folderPath)
    {
        // Trailing slash is needed so the prefix match works.
        if (!folderPath.EndsWith("/"))
        {
            folderPath += "/";
        }

        var deletedCount = 0;

        // List all objects with the given prefix
        var objects = _storageClient.ListObjectsAsync(_settings.BucketName, folderPath);

        await foreach (var obj in objects)
        {
            await _storageClient.DeleteObjectAsync(_settings.BucketName, obj.Name);
            deletedCount++;
        }

        return deletedCount;
    }

    public async Task DeleteObjectAsync(string objectPath)
    {
        try
        {
            await _storageClient.DeleteObjectAsync(_settings.BucketName, objectPath);
        }
        catch (Google.GoogleApiException ex)
            when (ex.HttpStatusCode == System.Net.HttpStatusCode.NotFound)
        {
            // Nothing to delete, treat as success.
            _logger.LogDebug("Object not found for deletion: {ObjectPath}", objectPath);
        }
    }

    public async Task UploadAsync(string objectPath, Stream content, string contentType)
    {
        await _storageClient.UploadObjectAsync(
            _settings.BucketName,
            objectPath,
            contentType,
            content
        );
    }
}
