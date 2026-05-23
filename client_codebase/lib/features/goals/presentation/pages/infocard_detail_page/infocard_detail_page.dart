import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

const EdgeInsets _contentPadding = EdgeInsets.symmetric(
  horizontal: AppSpacing.md,
);

class InfocardDetailPage extends StatelessWidget {
  const InfocardDetailPage({required this.infocardId, super.key});

  final String infocardId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GoalBloc, GoalBlocState>(
      builder: (context, state) {
        final infocard = state.allGoals.findInfocardById(infocardId);

        if (infocard == null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted && context.canPop()) {
              context.pop();
            }
          });
          return PageRoot(
            body: Center(child: AppText.body('InfoCard not found')),
          );
        }

        final heroAsset =
            infocard.imagePath ??
            _resolveFallbackImagePath(state.allGoals, infocard.id);

        return PageRoot(
          transparentAppBar: true,
          includePadding: false,
          useCustomBackArrow: true,
          body: CustomScrollView(
            slivers: [
              if (heroAsset != null)
                SliverToBoxAdapter(child: _buildHeroImage(heroAsset)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: _contentPadding,
                  child: _buildContent(context, infocard),
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: AppSpacing.xxl * 2),
              ),
            ],
          ),
        );
      },
    );
  }

  // infocard without its own image inherits an ancestor's hero
  String? _resolveFallbackImagePath(List<Goal> allGoals, String infocardId) {
    final owner = _findOwningGoal(allGoals, infocardId);
    var current = owner;
    while (current != null) {
      if (current.imagePath != null) return current.imagePath;
      current = current.parentGoal;
    }
    return null;
  }

  Goal? _findOwningGoal(List<Goal> goals, String infocardId) {
    for (final goal in goals) {
      for (final infocard in goal.connectedInfocards) {
        if (infocard.id == infocardId) return goal;
      }
      final found = _findOwningGoal(goal.subGoals, infocardId);
      if (found != null) return found;
    }
    return null;
  }

  Widget _buildHeroImage(String assetPath) {
    return FadingEdge(
      isVertical: true,
      fadeStart: false,
      fadeFraction: 0.5,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return AppImage.asset(
            assetPath: assetPath,
            width: constraints.maxWidth,
            fit: BoxFit.fitWidth,
          );
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, Infocard infocard) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.lg),
        AppText.body('Did you know?', colorType: AppColorType.textLight),
        const SizedBox(height: AppSpacing.xs),
        AppText.title(infocard.name),
        const SizedBox(height: AppSpacing.lg),

        if (infocard.content.isNotEmpty) ...[
          AppText.body(
            infocard.content,
            colorType: AppColorType.textLight,
          ),
        ],

        const SizedBox(height: AppSpacing.xl),

        if (!infocard.isRead) ...[
          AppButton.largePrimary(
            text: 'Mark as Read',
            icon: Icons.check_rounded,
            iconPadding: const EdgeInsetsGeometry.only(right: AppSpacing.xs),
            fullWidth: true,
            onPressed: () {
              context.read<GoalBloc>().add(
                GoalBlocEvent.completeInfocard(infocard.id),
              );
            },
          ),
        ] else ...[
          AppContainer(
            backgroundColor: AppColorType.transparent,
            showBorder: true,
            borderWidth: 2,
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const AppIcon(
                  icon: Icons.check_rounded,
                  color: AppColorType.primary,
                  size: 20,
                ),
                const SizedBox(width: AppSpacing.sm),
                AppText.medium(
                  'Already read',
                  colorType: AppColorType.primary,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
