import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/hierarchy_item.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/services/early_sub_goal_unlock_service.dart';
import 'package:scope/features/goals/domain/usecases/dto/unlock_sub_goal_early_dto.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/goals/presentation/modals/early_unlock_modal.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/cubit/early_unlock_cubit.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_dropdown_title.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_design/scope_design.dart';

class LockedSubGoalPlaceholder extends StatelessWidget {
  const LockedSubGoalPlaceholder({
    required this.placeholder,
    required this.parentGoal,
    required this.siblingItems,
    required this.siblingIndexOffset,
    super.key,
  });

  final LockedPlaceholder placeholder;
  final Goal parentGoal;
  final List<HierarchyItem> siblingItems;
  final int siblingIndexOffset;

  PremadeGoal get _premadeGoal => placeholder.premadeGoal;

  bool get _canEarlyUnlock {
    final currentIndex = siblingItems.indexWhere(
      (item) => item.sortOrder == placeholder.sortOrder,
    );
    if (currentIndex <= 0) return false;

    final previousItem = siblingItems[currentIndex - 1];
    if (previousItem is! ActiveGoal) return false;

    return EarlySubGoalUnlockService.isPreviousSiblingFullyComplete(
      previousItem.goal,
    );
  }

  @override
  Widget build(BuildContext context) {
    // always load so we can show the expected date even when unlock isn't ready
    context.read<EarlyUnlockCubit>().loadUnlockInfo(
      parentGoal: parentGoal,
      premadeSubGoal: _premadeGoal,
    );

    return Opacity(
      opacity: 0.5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppDropdown(
            customTitleWidget: _buildTitle(),
            initiallyExpanded: false,
            arrowColor: AppColorType.textLight,
            customLeading: _canEarlyUnlock
                ? _buildEarlyUnlockButton(context)
                : null,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildExpectedDate(context),
                  _buildLockedContent(),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    // banner already shows the ordinal, title uses the name or falls back
    final primaryText = _premadeGoal.name.isNotEmpty
        ? _premadeGoal.name
        : '${_premadeGoal.timePeriodType.displayName} '
              '${siblingIndexOffset + placeholder.sortOrder + 1}';

    return GoalDropdownTitle(
      primaryText: primaryText,
      subtitleText: 'Locked',
      isPlaceholder: true,
    );
  }

  // behind schedule falls back to now so we never show a past period
  Widget _buildExpectedDate(BuildContext context) {
    return BlocSelector<EarlyUnlockCubit, EarlyUnlockState, EarlyUnlockInfo?>(
      selector: (state) => state.unlockInfoByGoalId[_premadeGoal.id],
      builder: (context, info) {
        if (info == null) return const SizedBox.shrink();

        final now = DateTime.now();
        final expectedDate = now.isAfter(info.plannedStart)
            ? now
            : info.plannedStart;

        final formattedDate = expectedDate.timePeriodTitle(
          _premadeGoal.timePeriodType,
        );

        return SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            child: AppText.medium(
              'Expected time to unlock:  $formattedDate',
              colorType: AppColorType.textLight,
              boldText: true,
            ),
          ),
        );
      },
    );
  }

  Widget _buildLockedContent() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: AppText.medium(
        'You can unlock this goal early by finishing the previous goal and paying some goal for early unlock.',
        colorType: AppColorType.textDark,
      ),
    );
  }

  Widget _buildEarlyUnlockButton(BuildContext context) {
    return BlocSelector<EarlyUnlockCubit, EarlyUnlockState, EarlyUnlockInfo?>(
      selector: (state) => state.unlockInfoByGoalId[_premadeGoal.id],
      builder: (context, info) {
        if (info == null || !info.isEarlyUnlock) {
          return const SizedBox.shrink();
        }

        return BlocSelector<AuthBloc, AuthBlocState, int>(
          selector: (state) => state.currentUser?.goldAmount ?? 0,
          builder: (context, userGold) {
            final canAfford = userGold >= info.goldCost;

            return AppButton.text(
              text: 'Unlock now (${info.goldCost}g)',
              icon: Icons.lock_open_rounded,
              iconSize: AppSpacing.md,
              iconPadding: const EdgeInsetsGeometry.only(right: AppSpacing.xs),
              smallText: true,
              disabled: !canAfford,
              onPressed: () => _showEarlyUnlockModal(context, info),
            );
          },
        );
      },
    );
  }

  Future<void> _showEarlyUnlockModal(
    BuildContext context,
    EarlyUnlockInfo info,
  ) async {
    final confirmed = await EarlyUnlockModal.show(
      context,
      info: info,
      premadeGoal: _premadeGoal,
    );

    if ((confirmed ?? false) && context.mounted) {
      context.read<GoalBloc>().add(
        GoalBlocEvent.unlockSubGoalEarly(
          UnlockSubGoalEarlyDto(
            parentGoal: parentGoal,
            premadeSubGoal: _premadeGoal,
            goldCost: info.goldCost,
            plannedStart: info.plannedStart,
          ),
        ),
      );
    }
  }
}
