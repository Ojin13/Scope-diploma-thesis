import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:scope/features/onboarding/domain/models/onboarding_profile.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class SaveOnboardingToPrefsUseCase implements UseCase<bool, OnboardingProfile> {
  SaveOnboardingToPrefsUseCase(this._settingsRepository);
  final SettingsRepository _settingsRepository;

  @override
  Future<Result<bool>> call(OnboardingProfile profile) async {
    LoggerService.logDebug(
      'SaveOnboardingToPrefsUseCase: saving onboarding profile to prefs',
    );
    try {
      final json = jsonEncode(profile.toJson());
      return _settingsRepository.saveOnboardingProfile(profileJson: json);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to save onboarding profile to prefs';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
