abstract class PerformanceProvider {
  // Starts a trace and returns its ID for later stop/metric/attr calls.
  Future<String> startTrace(String name);

  Future<void> stopTrace(String traceId);

  // Sets the metric directly. Use incrementMetric to add instead.
  Future<void> putMetric(String traceId, String metricName, int value);

  // Adds to the existing metric value. Creates the metric if missing.
  Future<void> incrementMetric(
    String traceId,
    String metricName,
    int incrementBy,
  );

  // Attributes are key-value pairs for filtering traces in analytics.
  Future<void> putAttribute(
    String traceId,
    String attributeName,
    String value,
  );

  Future<void> setPerformanceCollectionEnabled({required bool enabled});
}
