import 'package:scope_core/layers/domain/models/base_model.dart';

class FormattedSyncResult {
  FormattedSyncResult({
    required this.syncedItems,
    required this.syncPerformedAt,
    this.serverResetAtUtc,
  });
  final Map<String, List<BaseModel>> syncedItems;
  final DateTime syncPerformedAt;

  // Mirrored into the local user row's lastResetAtUtc after upsert so the
  // next sync's clientResetAtUtc stays aligned with the server.
  final DateTime? serverResetAtUtc;
}
