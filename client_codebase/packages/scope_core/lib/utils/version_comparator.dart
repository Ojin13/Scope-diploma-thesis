class VersionComparator {
  VersionComparator._();

  // Numeric semver comparison. Missing or non-numeric segments count as 0,
  // so "1.2" is treated the same as "1.2.0".
  static bool isVersionBelow(String current, String minimum) {
    final currentParts = _parseSegments(current);
    final minimumParts = _parseSegments(minimum);
    final maxLength = currentParts.length > minimumParts.length
        ? currentParts.length
        : minimumParts.length;

    for (var i = 0; i < maxLength; i++) {
      final currentSegment = i < currentParts.length ? currentParts[i] : 0;
      final minimumSegment = i < minimumParts.length ? minimumParts[i] : 0;

      if (currentSegment < minimumSegment) {
        return true;
      }
      if (currentSegment > minimumSegment) {
        return false;
      }
    }

    return false;
  }

  static List<int> _parseSegments(String version) {
    return version
        .split('.')
        .map((segment) => int.tryParse(segment) ?? 0)
        .toList();
  }
}
