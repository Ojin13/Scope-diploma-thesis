import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/tasks/presentation/pages/lifegrid/tutorial/lifegrid_tutorial_cubit.dart';
import 'package:scope_design/scope_design.dart';

class LifegridTutorialOverlay extends StatelessWidget {
  const LifegridTutorialOverlay({super.key});

  static const String _verticalLottie = 'lib/app/assets/lottie/swipe_up.json';
  static const String _horizontalLottie =
      'lib/app/assets/lottie/swipe_right.json';

  // TODO(robin): finalize copy and move to ARB localization.
  static const String _verticalText =
      'Scroll up and down to browse all of your tasks for the selected period. '
      'Everything you have planned lives on this single grid.';
  static const String _horizontalText =
      'Swipe left and right to switch between Day, Week, Month and Year views. '
      "That's how you jump between different planning scopes.";
  static const String _confirmLabel = 'Got it';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LifegridTutorialCubit, LifegridTutorialState>(
      builder: (context, state) {
        if (state.stage == LifegridTutorialStage.hidden) {
          return const SizedBox.shrink();
        }

        final isVertical = state.stage == LifegridTutorialStage.verticalScroll;
        final lottieAsset = isVertical ? _verticalLottie : _horizontalLottie;
        final explanation = isVertical ? _verticalText : _horizontalText;

        return Positioned.fill(
          child: ColoredBox(
            color: Colors.black.withValues(alpha: 0.85),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 240,
                        child: AppLottieAnimation(
                          // key forces the controller to rebuild on asset swap
                          key: ValueKey(lottieAsset),
                          assetPath: lottieAsset,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppText.body(explanation, textAlign: TextAlign.center),
                      const SizedBox(height: AppSpacing.xl),
                      AppButton.largePrimary(
                        text: _confirmLabel,
                        fullWidth: true,
                        onPressed: () => context
                            .read<LifegridTutorialCubit>()
                            .confirmCurrentStage(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
