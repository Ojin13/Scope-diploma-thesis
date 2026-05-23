namespace Scope.Infrastructure.Configuration;

// Must stay in sync with GcsSettings.AllowedImageTypes on the backend and
// the ContentTypeExtractor on the client. When adding or removing a type,
// update all three places.
public static class ImageContentTypes
{
    public static readonly Dictionary<string, string> ContentTypeToExtension = new(
        StringComparer.OrdinalIgnoreCase
    )
    {
        ["image/jpeg"] = ".jpg",
        ["image/png"] = ".png",
        ["image/webp"] = ".webp",
        ["image/heic"] = ".heic",
    };
}
