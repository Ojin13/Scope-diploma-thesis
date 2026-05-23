import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:scope/features/onboarding/domain/models/onboarding_profile.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetOnboardingFromPrefsUseCase
    implements UseCase<OnboardingProfile?, NoParams> {
  GetOnboardingFromPrefsUseCase(this._settingsRepository);
  final SettingsRepository _settingsRepository;

  @override
  Future<Result<OnboardingProfile?>> call(NoParams _) async {
    try {
      final result = await _settingsRepository.getOnboardingProfile();

      switch (result) {
        case Failure():
          // no saved profile yet, normal on first launch
          return const Success(null);
        case Success(:final value):
          final json = jsonDecode(value) as Map<String, dynamic>;
          return Success(OnboardingProfile.fromJson(json));
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to load onboarding profile from prefs';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
