import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';

@injectable
class SetAnalyticsConsentUseCase implements UseCase<void, bool> {
  SetAnalyticsConsentUseCase(
    this.settingsRepository,
    this.settingsService,
    this.analyticsService,
  );
  final SettingsRepository settingsRepository;
  final SettingsService settingsService;
  final AnalyticsService analyticsService;

  @override
  Future<Result<void>> call(bool isEnabled) async {
    LoggerService.logDebug(
      'SetAnalyticsConsentUseCase: setting analytics consent enabled=$isEnabled',
    );
    try {
      final result = await settingsRepository.setAnalyticsConsent(
        isEnabled: isEnabled,
      );

      switch (result) {
        case Success():
          settingsService.updateSettingsStream(analyticsConsent: isEnabled);
          await analyticsService.updateCollectionEnabled(enabled: isEnabled);

          LoggerService.logDebug('Analytics consent set to $isEnabled');
          return const Success(null);
        case Failure(:final message):
          LoggerService.logError('Failed to set analytics consent', message);
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set analytics consent';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
