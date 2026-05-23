import 'dart:ui' as ui;
import 'package:injectable/injectable.dart';
import 'package:scope_core/l10n/l10n.dart';

// Localized strings without needing a BuildContext from the core package.
@LazySingleton()
class TranslationService {
  AppLocalizations get l10n {
    // System locale, falls back to English if not supported.
    final systemLocale = ui.PlatformDispatcher.instance.locale;
    const supportedLocales = AppLocalizations.supportedLocales;

    final locale = supportedLocales.contains(systemLocale)
        ? systemLocale
        : const ui.Locale('en');

    return lookupAppLocalizations(locale);
  }
}
