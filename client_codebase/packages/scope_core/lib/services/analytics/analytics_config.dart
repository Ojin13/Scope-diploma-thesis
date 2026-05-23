class AnalyticsConfig {
  const AnalyticsConfig({
    required this.environment,
    this.sessionTimeoutMinutes = 30,
  });

  // debug or production. Attached to every event so we can filter debug
  // traffic out of reports. Firebase handles the rest (version, platform, OS).
  final String environment;

  final int sessionTimeoutMinutes;
}
