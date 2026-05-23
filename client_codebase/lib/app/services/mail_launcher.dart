import 'package:flutter/services.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> launchEmailOrCopy({
  required String email,
  required bool mounted,
}) async {
  final mailUri = Uri.parse('mailto:$email');
  final launched = await launchUrl(mailUri);
  if (!launched) {
    if (!mounted) return;
    await Clipboard.setData(ClipboardData(text: email));
    getIt<SnackBarService>().showSnackBar(
      message: 'Email copied to clipboard',
      type: SnackBarType.success,
    );
  }
}
