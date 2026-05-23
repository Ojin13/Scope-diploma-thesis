import 'package:flutter/material.dart';
import 'package:scope/app/router/app_router.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/panels/app_container.dart';

class BottomSheetService {
  static Future<T?> showBottomSheet<T>({
    required Widget child,
    BuildContext? customContext,
    bool isDismissible = true,
    bool scrollableContent = false,
    double sheetExtend = 0.45,
    bool usePadding = true,
    bool showHandle = true,
  }) {
    return showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.baseRadius),
        ),
      ),
      barrierColor: Colors.black87,
      backgroundColor: Theme.of(
        AppRouter.rootContext,
      ).extension<AppColors>()?.getColor(AppColorType.backgroundColor),
      context: customContext ?? AppRouter.rootContext,
      showDragHandle: false,
      useRootNavigator: true,
      isScrollControlled: true,
      isDismissible: isDismissible,
      builder: (context) => DraggableScrollableSheet(
        snap: true,
        initialChildSize: sheetExtend,
        minChildSize: sheetExtend,
        maxChildSize: sheetExtend,
        expand: false,
        builder: (context, scrollController) {
          return SizedBox(
            width: double.infinity,
            child: Column(
              children: [
                if (showHandle) ...[
                  const SizedBox(height: AppSpacing.md),
                  const AppContainer(
                    width: 60,
                    height: 6,
                    backgroundColor: AppColorType.containerDecoration,
                    customRadius: 100,
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                Expanded(
                  child: scrollableContent
                      ? SingleChildScrollView(
                          controller: scrollController,
                          child: Padding(
                            padding: usePadding
                                ? const EdgeInsetsGeometry.only(
                                    left: AppSpacing.md,
                                    right: AppSpacing.md,
                                    bottom: AppSpacing.xxl,
                                  )
                                : EdgeInsets.zero,
                            child: child,
                          ),
                        )
                      : Padding(
                          padding: usePadding
                              ? const EdgeInsetsGeometry.only(
                                  top: AppSpacing.md,
                                  left: AppSpacing.md,
                                  right: AppSpacing.md,
                                  bottom: AppSpacing.xxl,
                                )
                              : EdgeInsets.zero,
                          child: child,
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
