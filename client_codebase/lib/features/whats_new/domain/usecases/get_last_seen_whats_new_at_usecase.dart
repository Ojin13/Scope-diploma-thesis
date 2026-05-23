import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class GetLastSeenWhatsNewAtUseCase {
  GetLastSeenWhatsNewAtUseCase(this._settingsRepository);

  final SettingsRepository _settingsRepository;

  Future<Result<DateTime?>> call() async {
    try {
      return await _settingsRepository.getLastSeenWhatsNewAt();
    } on Exception catch (e, stackTrace) {
      const msg = "Failed to read last-seen What's New timestamp";
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
