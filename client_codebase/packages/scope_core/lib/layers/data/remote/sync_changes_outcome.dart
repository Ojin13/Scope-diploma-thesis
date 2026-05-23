import 'package:scope_core/layers/data/remote/dto/sync/response/sync_response_dto.dart';
import 'package:scope_core/utils/api_error_code.dart';

// Sealed type instead of Result so SyncService can switch exhaustively
// on the reset-required and account-deleted cases that drive specific
// recovery flows.
sealed class SyncChangesOutcome {
  const SyncChangesOutcome();
}

// Server accepted the sync and sent back a delta to apply.
final class SyncChangesSucceeded extends SyncChangesOutcome {
  const SyncChangesSucceeded(this.response);
  final SyncResponseDto response;
}

// 409 RESET_REQUIRED. Client must run the remote-reset flow and adopt
// serverResetAtUtc into the local user row before retrying. Null means
// the 409 body didn't carry the timestamp - tolerated so a malformed
// body doesn't wedge the recovery path.
final class SyncChangesResetRequired extends SyncChangesOutcome {
  const SyncChangesResetRequired(this.serverResetAtUtc);
  final DateTime? serverResetAtUtc;
}

// 409 ACCOUNT_DELETED. Account was deleted on another device, client
// must sign out.
final class SyncChangesAccountDeleted extends SyncChangesOutcome {
  const SyncChangesAccountDeleted();
}

// Anything else (network, 500s, unexpected codes, parse fails). Caller
// retries on its normal backoff.
final class SyncChangesFailed extends SyncChangesOutcome {
  const SyncChangesFailed(this.message, {this.errorCode});
  final String message;
  final ApiErrorCode? errorCode;
}
