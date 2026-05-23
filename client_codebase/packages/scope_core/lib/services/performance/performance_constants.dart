// Single source of truth for performance trace names, metrics, and attributes.
abstract final class PerformanceConstants {
  // Sync traces

  static const String syncFullOperation = 'sync_full_operation';

  static const String syncPhaseCollectChanges = 'sync_phase_collect_changes';

  static const String syncPhaseEncrypt = 'sync_phase_encrypt';

  static const String syncPhaseNetwork = 'sync_phase_network';

  static const String syncPhaseDecrypt = 'sync_phase_decrypt';

  static const String syncPhaseUpsert = 'sync_phase_upsert';

  // Sync metrics

  static const String metricEntitiesSent = 'entities_sent';

  static const String metricEntitiesReceived = 'entities_received';

  static const String metricEncryptionCalls = 'encryption_calls';

  static const String metricDecryptionCalls = 'decryption_calls';

  static const String metricDatabaseWrites = 'database_writes';

  // Sync attributes

  // Values: success, failure.
  static const String attrSyncStatus = 'sync_status';

  // Values: network, encryption, database, exception, collect_phase.
  static const String attrErrorType = 'error_type';

  // Values: true, false.
  static const String attrHasConflicts = 'has_conflicts';
}

enum PerformanceSyncStatus {
  success('success'),
  failure('failure');

  const PerformanceSyncStatus(this.value);

  final String value;
}

enum PerformanceSyncErrorType {
  collectPhase('collect_phase'),
  network('network'),
  exception('exception');

  const PerformanceSyncErrorType(this.value);

  final String value;
}
