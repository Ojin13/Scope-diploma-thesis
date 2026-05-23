import 'package:injectable/injectable.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class LifegridTutorialPreferencesService {
  static const String _shownLifegridTutorialKey = 'shown_lifegrid_tutorial';

  Future<bool> hasSeenLifegridTutorial() async {
    try {
      final prefs = SharedPreferencesAsync();
      return await prefs.getBool(_shownLifegridTutorialKey) ?? false;
    } on Exception catch (error, stackTrace) {
      LoggerService.logError(
        'Failed to read lifegrid tutorial flag',
        error,
        stackTrace,
      );
      // fail safe, never block the UI on a prefs read error
      return true;
    }
  }

  Future<void> markLifegridTutorialSeen() async {
    try {
      final prefs = SharedPreferencesAsync();
      await prefs.setBool(_shownLifegridTutorialKey, true);
    } on Exception catch (error, stackTrace) {
      LoggerService.logError(
        'Failed to persist lifegrid tutorial flag',
        error,
        stackTrace,
      );
    }
  }
}
