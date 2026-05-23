import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class BannerImageSelector extends StatelessWidget {
  const BannerImageSelector({
    required this.onTap,
    super.key,
    this.selectedImageData,
    this.placeholder,
    this.height = 180,
  });

  final VoidCallback onTap;
  final Uint8List? selectedImageData;

  final Widget? placeholder;
  final double height;

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>();

    return AppContainer(
      height: height,
      largeRadius: true,
      backgroundColor: AppColorType.container,
      showBorder: true,
      borderColor: AppColorType.primaryTransparent,
      borderWidth: 3,
      onTap: onTap,
      child: selectedImageData != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.baseRadius),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppImage.memory(
                    imageData: selectedImageData!,
                    fit: BoxFit.cover,
                  ),
                ],
              ),
            )
          : placeholder ?? _buildDefaultPlaceholder(appColors),
    );
  }

  Widget _buildDefaultPlaceholder(AppColors? appColors) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const AppIcon(
            icon: Icons.add_photo_alternate_rounded,
            size: 48,
            color: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppText.body(
            'Tap to select image',
            colorType: AppColorType.textLight,
          ),
        ],
      ),
    );
  }
}
