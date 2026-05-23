import 'package:injectable/injectable.dart';

// Routes the next authenticated redirect to PostRecoverySyncRoute instead
// of home. Static backing field so the flag survives getIt.reset() during
// reInitializeApp. Also carries a pending snackbar message so the "reset
// on another device" toast can wait until the sync page navigates home.
@lazySingleton
class PendingPostResetSyncHolder {
  static bool _pending = false;
  static String? _pendingSnackbarMessage;

  bool get isPending => _pending;
  String? get pendingSnackbarMessage => _pendingSnackbarMessage;

  void markPending({String? snackbarMessage}) {
    _pending = true;
    _pendingSnackbarMessage = snackbarMessage;
  }

  void clearPendingFlag() {
    _pending = false;
  }

  String? consumeSnackbarMessage() {
    final msg = _pendingSnackbarMessage;
    _pendingSnackbarMessage = null;
    return msg;
  }
}
