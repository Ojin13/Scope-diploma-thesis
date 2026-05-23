import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class AppNavigationBar extends StatelessWidget {
  const AppNavigationBar({
    required this.currentIndex,
    required this.destinations,
    super.key,
    this.onDestinationSelected,
  });

  final void Function(int)? onDestinationSelected;
  final int currentIndex;
  final List<Widget> destinations;

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>()!;
    final selectedColor = appColors.primary;
    final unselectedColor = appColors.textDark;

    return NavigationBarTheme(
      data: NavigationBarThemeData(
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: selectedColor);
          }
          return IconThemeData(color: unselectedColor);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppTextStyles.small.copyWith(
              color: selectedColor,
              fontWeight: FontWeight.w600,
            );
          }

          return AppTextStyles.small.copyWith(
            color: unselectedColor,
            fontWeight: FontWeight.w600,
          );
        }),
      ),
      child: NavigationBar(
        selectedIndex: currentIndex,
        destinations: destinations,
        onDestinationSelected: onDestinationSelected,
        height: 65,
        indicatorColor: Colors.transparent,
        labelPadding: EdgeInsets.zero,
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? appColors.getColor(AppColorType.black)
            : appColors.getColor(AppColorType.white),
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return appColors.getColor(AppColorType.transparent);
          }
          return Colors.transparent;
        }),
      ),
    );
  }
}
