import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';

class LoadingPage extends StatelessWidget {
  const LoadingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>();
    final backgroundColor = appColors!.getColor(AppColorType.backgroundColor);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: const Center(child: AppLoader()),
    );
  }
}
