import 'package:scope_core/services/logger_service.dart';

// Checks analytics events against Firebase limits.
// Names: 1-40 chars, letter first, alphanumeric + underscores.
// String values: up to 100 chars. Max 500 distinct events per app.
abstract final class AnalyticsValidator {
  static const int maxEventNameLength = 40;
  static const int maxParameterNameLength = 40;
  static const int maxParameterValueLength = 100;
  static const int maxEventCount = 500;

  // Returns true if valid. Logs a warning otherwise.
  static bool validateEventName(String name) {
    if (name.isEmpty) {
      LoggerService.logWarning('Analytics: Event name cannot be empty');
      return false;
    }

    if (name.length > maxEventNameLength) {
      LoggerService.logWarning(
        'Analytics: Event name "$name" exceeds $maxEventNameLength chars (${name.length} chars)',
      );
      return false;
    }

    if (!RegExp(r'^[a-zA-Z][a-zA-Z0-9_]*$').hasMatch(name)) {
      LoggerService.logWarning(
        'Analytics: Event name "$name" must start with letter and contain only alphanumeric + underscores',
      );
      return false;
    }

    return true;
  }

  // Returns true if valid. Logs a warning otherwise.
  static bool validateParameterName(String name) {
    if (name.isEmpty) {
      LoggerService.logWarning('Analytics: Parameter name cannot be empty');
      return false;
    }

    if (name.length > maxParameterNameLength) {
      LoggerService.logWarning(
        'Analytics: Parameter name "$name" exceeds $maxParameterNameLength chars (${name.length} chars)',
      );
      return false;
    }

    if (!RegExp(r'^[a-zA-Z][a-zA-Z0-9_]*$').hasMatch(name)) {
      LoggerService.logWarning(
        'Analytics: Parameter name "$name" must start with letter and contain only alphanumeric + underscores',
      );
      return false;
    }

    return true;
  }

  // Returns true if valid. Logs a warning otherwise.
  static bool validateParameterValue(String value) {
    if (value.length > maxParameterValueLength) {
      LoggerService.logWarning(
        'Analytics: Parameter value exceeds $maxParameterValueLength chars (${value.length} chars). Value will be truncated by Firebase.',
      );
      return false;
    }

    return true;
  }

  // Warns on violations but does not block the event.
  static void validateParameters(Map<String, Object>? parameters) {
    if (parameters == null || parameters.isEmpty) {
      return;
    }

    for (final entry in parameters.entries) {
      validateParameterName(entry.key);

      if (entry.value is String) {
        validateParameterValue(entry.value as String);
      }
    }
  }
}
