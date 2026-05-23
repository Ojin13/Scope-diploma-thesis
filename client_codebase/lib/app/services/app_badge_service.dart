import 'package:app_badge_plus/app_badge_plus.dart';
import 'package:scope_core/services/logger_service.dart';

// Badge is always set to 1 (never accumulates) and cleared on app open.
// Visual cue only, not a pending-item count.
class AppBadgeService {
  static Future<void> showBadge() async {
    try {
      await AppBadgePlus.updateBadge(1);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError('Failed to set app badge', e, stackTrace);
    }
  }

  static Future<void> clearBadge() async {
    try {
      await AppBadgePlus.updateBadge(0);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError('Failed to clear app badge', e, stackTrace);
    }
  }
}
