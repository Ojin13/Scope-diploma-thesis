import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class MarkWhatsNewAsSeenUseCase {
  MarkWhatsNewAsSeenUseCase(this._settingsRepository);

  final SettingsRepository _settingsRepository;

  // caller picks the stamp, usually max of now and newest item,
  // so the dot clears through clock drift or future-dated posts
  Future<Result<DateTime>> call(DateTime stamp) async {
    try {
      final result = await _settingsRepository.setLastSeenWhatsNewAt(
        time: stamp,
      );
      switch (result) {
        case Success():
          return Success(stamp);
        case Failure(:final message):
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = "Failed to mark What's New as seen";
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
