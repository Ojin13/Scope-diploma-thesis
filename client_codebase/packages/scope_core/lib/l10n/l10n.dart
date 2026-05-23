import 'package:flutter/widgets.dart';
import 'package:scope_core/l10n/gen/app_localizations.dart';

export 'gen/app_localizations.dart';

// Shortcut so widgets can reach AppLocalizations via context.intl.
extension AppLocalizationsX on BuildContext {
  AppLocalizations get intl => AppLocalizations.of(this);
}
