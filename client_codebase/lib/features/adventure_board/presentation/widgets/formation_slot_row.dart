import 'package:flutter/material.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class FormationSlotRow extends StatelessWidget {
  const FormationSlotRow({
    required this.slots,
    required this.positionLabels,
    required this.soldierMap,
    required this.onSwap,
    super.key,
  });

  // null entries are empty slots
  final List<String?> slots;
  final List<String> positionLabels;
  final Map<String, Soldier> soldierMap;
  final void Function(int fromSlot, int toSlot) onSwap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < slots.length; i++) ...[
          if (i > 0) const SizedBox(width: AppSpacing.lg),
          _FormationSlot(
            slotIndex: i,
            label: positionLabels[i],
            soldier: slots[i] != null ? soldierMap[slots[i]] : null,
            onSwap: onSwap,
          ),
        ],
      ],
    );
  }
}

class _FormationSlot extends StatelessWidget {
  const _FormationSlot({
    required this.slotIndex,
    required this.label,
    required this.onSwap,
    this.soldier,
  });

  final int slotIndex;
  final String label;
  final Soldier? soldier;
  final void Function(int fromSlot, int toSlot) onSwap;

  @override
  Widget build(BuildContext context) {
    return DragTarget<int>(
      onAcceptWithDetails: (details) => onSwap(details.data, slotIndex),
      builder: (context, candidateData, rejectedData) {
        final isDropTarget = candidateData.isNotEmpty;

        Widget buildColumn({
          Soldier? displaySoldier,
          bool isDragSource = false,
        }) {
          return Column(
            children: [
              _SlotBox(
                soldier: displaySoldier,
                isDropTarget: isDropTarget && !isDragSource,
                isDragSource: isDragSource,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppText.small(
                label,
                colorType: displaySoldier != null && !isDragSource
                    ? AppColorType.textLight
                    : AppColorType.textDark,
              ),
            ],
          );
        }

        if (soldier == null) {
          return buildColumn();
        }

        return LongPressDraggable<int>(
          delay: const Duration(milliseconds: 50),
          data: slotIndex,
          feedback: Material(
            color: Colors.transparent,
            child: Opacity(
              opacity: 0.8,
              child: _SlotBox(soldier: soldier),
            ),
          ),
          childWhenDragging: buildColumn(isDragSource: true),
          child: buildColumn(displaySoldier: soldier),
        );
      },
    );
  }
}

class _SlotBox extends StatelessWidget {
  const _SlotBox({
    this.soldier,
    this.isDropTarget = false,
    this.isDragSource = false,
  });

  final Soldier? soldier;
  final bool isDropTarget;
  final bool isDragSource;

  @override
  Widget build(BuildContext context) {
    AppColorType bgColor;
    if (isDragSource) {
      bgColor = AppColorType.containerDark;
    } else if (isDropTarget) {
      bgColor = AppColorType.primaryTransparent;
    } else if (soldier != null) {
      bgColor = AppColorType.primaryTransparent;
    } else {
      bgColor = AppColorType.container;
    }

    return AppContainer(
      width: 64,
      height: 64,
      showBorder: true,
      useDashedBorder: true,
      borderColor: isDropTarget
          ? AppColorType.primary
          : soldier != null
          ? AppColorType.primaryTransparent
          : AppColorType.containerDecoration,
      backgroundColor: bgColor,
      child: soldier != null && !isDragSource
          ? (soldier!.imagePath.isNotEmpty
                ? Image.asset(soldier!.imagePath, fit: BoxFit.cover)
                : const AppIcon(
                    icon: Icons.person_rounded,
                    color: AppColorType.primary,
                    size: 28,
                  ))
          : AppIcon(
              icon: isDragSource
                  ? Icons.open_with_rounded
                  : Icons.person_outline_rounded,
              color: AppColorType.textDark,
              size: 28,
            ),
    );
  }
}
