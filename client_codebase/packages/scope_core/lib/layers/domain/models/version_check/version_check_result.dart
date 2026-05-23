enum UpdateRequirement {
  // App version is current. No action.
  none,

  // Below recommended. Show a dismissable prompt.
  softUpdate,

  // Below minimum. Block access until the user updates.
  forceUpdate,
}

class VersionCheckResult {
  const VersionCheckResult({
    required this.requirement,
    this.storeUrl = '',
  });

  final UpdateRequirement requirement;
  final String storeUrl;
}
