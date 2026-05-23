// Never show minVersion or recommendedVersion in the UI. They can carry a
// 4th build-number segment (e.g. 1.2.5.50) used only for comparison.
// Display versions always come from PackageInfo, formatted as vX.Y.Z (build).
class VersionConfig {
  const VersionConfig({
    required this.minVersion,
    required this.recommendedVersion,
    required this.storeUrl,
  });

  // Versions below this get force-updated. Accepts 3 or 4 segments; a
  // 4th segment lets us gate on build number without a semver bump.
  final String minVersion;

  // Versions below this get a soft update prompt. Same segment rules as
  // minVersion.
  final String recommendedVersion;

  final String storeUrl;
}
