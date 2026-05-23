import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';

@injectable
class ChangeThemeUseCase implements UseCase<void, ThemeMode> {
  ChangeThemeUseCase(
    this.settingsRepository,
    this.translationService,
    this.settingsService,
  );
  final SettingsRepository settingsRepository;
  final TranslationService translationService;
  final SettingsService settingsService;

  @override
  Future<Result<void>> call(ThemeMode themeMode) async {
    LoggerService.logDebug(
      'ChangeThemeUseCase: changing theme to ${themeMode.name}',
    );
    try {
      final result = await settingsRepository.setThemeSettings(
        themeMode: themeMode,
      );

      switch (result) {
        case Failure():
          return result;
        case Success():
          settingsService.updateSettingsStream(themeMode: themeMode);
          return const Success(null);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to change theme';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
