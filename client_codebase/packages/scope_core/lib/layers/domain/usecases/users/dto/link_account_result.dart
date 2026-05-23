import 'package:scope_core/layers/domain/models/users/app_user.dart';

class LinkAccountResult {
  LinkAccountResult({required this.user, required this.recoveryCode});
  final AppUser user;
  final String recoveryCode;
}
