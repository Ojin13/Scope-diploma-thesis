import 'package:flutter/material.dart';
import 'package:scope_design/theme/app_theme.dart';
import 'package:scope_design/widgets/loaders/app_loader.dart';

// Shown during app reinitialization (logout/account deletion).
class LoadingSplash extends StatelessWidget {
  const LoadingSplash({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.dark,
      home: const Scaffold(
        body: Center(child: AppLoader()),
      ),
    );
  }
}
