import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/presentation/models/unit_display_stats.dart';
import 'package:scope/features/battle/presentation/widgets/battle_action_bar.dart';
import 'package:scope/features/battle/presentation/widgets/battle_stats_panel.dart';
import 'package:scope_design/scope_design.dart';

class BattleBottomSection extends StatelessWidget {
  const BattleBottomSection({
    required this.statsDisplayData,
    required this.statsDisplayUnitId,
    required this.activeUnit,
    required this.inspectedUnit,
    required this.isPlayerTurn,
    required this.selectedSkillId,
    required this.isSwapMode,
    required this.hasSwapTargets,
    required this.skillPendingConfirmation,
    required this.onSkillSelected,
    required this.onSkillCancelled,
    required this.inspectedSelectedSkillId,
    required this.availableSkills,
    required this.onInspectedSkillSelected,
    required this.onInspectedSkillCancelled,
    this.inspectedUnitSkills = const [],
    this.isSkipSelected = false,
    this.onSwapToggled,
    this.onSkillConfirmed,
    this.onSkipToggled,
    this.onSkipConfirmed,
    super.key,
  });

  final UnitDisplayStats? statsDisplayData;

  final String? statsDisplayUnitId;
  final BattleUnit? activeUnit;
  final BattleUnit? inspectedUnit;
  final bool isPlayerTurn;
  final String? selectedSkillId;
  final bool isSwapMode;
  final bool hasSwapTargets;
  final bool skillPendingConfirmation;
  final bool isSkipSelected;
  final ValueChanged<String> onSkillSelected;
  final VoidCallback onSkillCancelled;
  final VoidCallback? onSwapToggled;
  final VoidCallback? onSkillConfirmed;
  final VoidCallback? onSkipToggled;
  final VoidCallback? onSkipConfirmed;
  final String? inspectedSelectedSkillId;
  final List<SkillDefinition> availableSkills;
  final List<SkillDefinition> inspectedUnitSkills;
  final ValueChanged<String> onInspectedSkillSelected;
  final VoidCallback onInspectedSkillCancelled;

  @override
  Widget build(BuildContext context) {
    // System gesture inset (home indicator / nav gesture area). Applied as inner padding of the
    // bottom-most card so its background extends to the screen edge while content stays clear of
    // the system gesture area.
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    final actionBar = (isPlayerTurn && activeUnit != null)
        ? _buildActionBar(extraBottomPadding: bottomInset)
        : null;

    // Stable key tied to the unit actually displayed in the stats panel. Using the id (not the
    // whole UnitDisplayStats, which is recreated every frame and has identity-based equality)
    // avoids re-animating on every HP / effect tick of the same unit.
    final displayUnitId = statsDisplayUnitId ?? '_empty';

    return SizedBox.expand(
      child: AppContainer(
        roundTL: false,
        roundTR: false,
        roundBL: false,
        roundBR: false,
        backgroundColor: AppColorType.containerHeader,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          // Default layoutBuilder centers children in the container, which makes content briefly
          // "jump" to center during the cross-fade. Pin to top so the old and new panel stay anchored.
          layoutBuilder: (currentChild, previousChildren) {
            return Stack(
              alignment: Alignment.topCenter,
              children: [
                ...previousChildren,
                if (currentChild != null) currentChild,
              ],
            );
          },
          child: SingleChildScrollView(
            key: ValueKey(displayUnitId),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                BattleStatsPanel(
                  stats: statsDisplayData,
                  extraBottomPadding: actionBar == null ? bottomInset : 0,
                ),
                if (actionBar != null) actionBar,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget? _buildActionBar({required double extraBottomPadding}) {
    if (inspectedUnit != null &&
        inspectedUnit!.sourceType == BattleUnitType.soldier) {
      return BattleActionBar(
        activeUnit: inspectedUnit!,
        availableSkills: inspectedUnitSkills,
        selectedSkillId: inspectedSelectedSkillId,
        isViewOnly: true,
        extraBottomPadding: extraBottomPadding,
        onSkillSelected: onInspectedSkillSelected,
        onSkillCancelled: onInspectedSkillCancelled,
      );
    }

    if (inspectedUnit != null) {
      return null;
    }

    // Normal mode: active unit's full controls.
    return BattleActionBar(
      activeUnit: activeUnit!,
      availableSkills: availableSkills,
      selectedSkillId: selectedSkillId,
      isSwapMode: isSwapMode,
      hasSwapTargets: hasSwapTargets,
      skillPendingConfirmation: skillPendingConfirmation,
      isSkipSelected: isSkipSelected,
      extraBottomPadding: extraBottomPadding,
      onSkillSelected: onSkillSelected,
      onSkillCancelled: onSkillCancelled,
      onSwapToggled: onSwapToggled,
      onSkillConfirmed: onSkillConfirmed,
      onSkipToggled: onSkipToggled,
      onSkipConfirmed: onSkipConfirmed,
    );
  }
}
