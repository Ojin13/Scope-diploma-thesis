import 'package:scope_core/utils/mockable_date.dart';

class CachedUrl {
  const CachedUrl(this.url, this.expiresAt);
  final String url;
  final DateTime expiresAt;

  bool isExpiringSoon(Duration buffer) {
    return MockableDate.utcNow().add(buffer).isAfter(expiresAt);
  }

  bool get isExpired => MockableDate.utcNow().isAfter(expiresAt);
}
