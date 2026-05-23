import 'package:injectable/injectable.dart';

// Holds a recovery code in memory for the display page. Never persisted
// or placed in URLs. Cleared on read; expired on reload.
@lazySingleton
class RecoveryCodeHolder {
  String? _recoveryCode;
  bool _isPostRecovery = false;

  String? get recoveryCode => _recoveryCode;
  bool get isPostRecovery => _isPostRecovery;

  void set(String code, {bool isPostRecovery = false}) {
    _recoveryCode = code;
    _isPostRecovery = isPostRecovery;
  }

  void clear() {
    _recoveryCode = null;
    _isPostRecovery = false;
  }
}
