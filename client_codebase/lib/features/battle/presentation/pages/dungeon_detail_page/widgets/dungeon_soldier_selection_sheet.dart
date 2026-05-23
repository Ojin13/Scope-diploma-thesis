import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/features/adventure_board/presentation/widgets/formation_slot_row.dart';
import 'package:scope/features/adventure_board/presentation/widgets/soldier_selection_card.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_bloc.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_design/scope_design.dart';

// Soldier selection sheet for dungeon battles. Required habit soldiers are auto-placed and
// cannot be removed. Remaining slots can be filled with any other good-habit soldier.
class DungeonSoldierSelectionSheet extends StatefulWidget {
  const DungeonSoldierSelectionSheet({
    required this.dungeonId,
    required this.requiredPremadeHabitIds,
    this.allowedHabitIds,
    super.key,
  });

  final String dungeonId;
  final List<String> requiredPremadeHabitIds;

  // Habit IDs from the goal hierarchy. Only soldiers from these habits are shown. If null, all
  // non-bad-habit soldiers are shown (fallback).
  final Set<String>? allowedHabitIds;

  static Future<void> show(
    BuildContext context, {
    required String dungeonId,
    required List<String> requiredPremadeHabitIds,
    Set<String>? allowedHabitIds,
  }) {
    return BottomSheetService.showBottomSheet(
      scrollableContent: true,
      sheetExtend: 0.75,
      child: DungeonSoldierSelectionSheet(
        dungeonId: dungeonId,
        requiredPremadeHabitIds: requiredPremadeHabitIds,
        allowedHabitIds: allowedHabitIds,
      ),
    );
  }

  @override
  State<DungeonSoldierSelectionSheet> createState() =>
      _DungeonSoldierSelectionSheetState();
}

class _DungeonSoldierSelectionSheetState
    extends State<DungeonSoldierSelectionSheet> {
  static const int _maxSlots = 3;

  final List<String?> _slots = List<String?>.filled(_maxSlots, null);

  // IDs of required soldiers - cannot be deselected.
  final Set<String> _requiredSoldierIds = {};

  bool _initialized = false;

  int get _selectedCount => _slots.where((id) => id != null).length;

  List<String> get _positionLabels => ['Back', 'Middle', 'Front liner'];

  void _initRequiredSoldiers(List<Soldier> requiredSoldiers) {
    if (_initialized) return;
    _initialized = true;

    for (var i = 0; i < requiredSoldiers.length && i < _maxSlots; i++) {
      _slots[i] = requiredSoldiers[i].id;
      _requiredSoldierIds.add(requiredSoldiers[i].id);
    }
  }

  bool _isSoldierSelected(String soldierId) => _slots.contains(soldierId);

  void _toggleSelection(String soldierId) {
    if (_requiredSoldierIds.contains(soldierId)) return;

    setState(() {
      final existingSlot = _slots.indexOf(soldierId);
      if (existingSlot != -1) {
        _slots[existingSlot] = null;
      } else {
        final emptySlot = _slots.indexOf(null);
        if (emptySlot != -1) {
          _slots[emptySlot] = soldierId;
        }
      }
    });
  }

  void _swapSlots(int fromSlot, int toSlot) {
    if (fromSlot == toSlot) return;
    setState(() {
      final temp = _slots[fromSlot];
      _slots[fromSlot] = _slots[toSlot];
      _slots[toSlot] = temp;
    });
  }

  void _startBattle() {
    Navigator.of(context).pop();
    final compactedIds = _slots.whereType<String>().toList();
    BattleRoute(
      dungeonId: widget.dungeonId,
      squadIndex: 0,
      soldierIds: compactedIds.reversed.toList(),
    ).push<void>(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HabitBloc, HabitBlocState>(
      builder: (context, habitState) {
        final requiredSoldiers = <Soldier>[];
        final optionalSoldiers = <Soldier>[];

        for (final habit in habitState.habits) {
          if (habit.isBadHabit) continue;
          if (habit.soldier == null || habit.soldier!.isDeleted) continue;

          final isRequired = widget.requiredPremadeHabitIds.contains(
            habit.premadeHabitId,
          );
          if (!isRequired &&
              widget.allowedHabitIds != null &&
              !widget.allowedHabitIds!.contains(habit.id)) {
            continue;
          }

          final soldier = habit.soldier!;
          if (isRequired) {
            requiredSoldiers.add(soldier);
          } else {
            optionalSoldiers.add(soldier);
          }
        }

        _initRequiredSoldiers(requiredSoldiers);

        final allSoldiers = [...requiredSoldiers, ...optionalSoldiers];
        final soldierMap = {
          for (final s in allSoldiers) s.id: s,
        };

        final showOptional = widget.requiredPremadeHabitIds.length < _maxSlots;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText.body(
              'Party Formation',
              boldText: true,
              bigBody: true,
              colorType: AppColorType.textPrimary,
              fontFamily: AppFontFamily.eightBitDragon,
            ),
            const SizedBox(height: AppSpacing.xxs),
            AppText.medium(
              'Assign positions for your companions. You can select only habit companions that are connected to this goal.',
              colorType: AppColorType.textLight,
            ),
            const SizedBox(height: AppSpacing.md),
            FormationSlotRow(
              slots: _slots,
              positionLabels: _positionLabels,
              soldierMap: soldierMap,
              onSwap: _swapSlots,
            ),
            const SizedBox(height: AppSpacing.md),
            if (requiredSoldiers.isNotEmpty) ...[
              AppText.small(
                'REQUIRED COMPANIONS',
                boldText: true,
                colorType: AppColorType.textLight,
              ),
              const SizedBox(height: AppSpacing.sm),
              for (final soldier in requiredSoldiers)
                SoldierSelectionCard(
                  soldier: soldier,
                  isSelected: _isSoldierSelected(soldier.id),
                  isRequired: true,
                  onTap: () => _toggleSelection(soldier.id),
                ),
            ],
            if (showOptional && optionalSoldiers.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              AppText.small(
                'AVAILABLE COMPANIONS',
                boldText: true,
                colorType: AppColorType.textLight,
              ),
              const SizedBox(height: AppSpacing.sm),
              for (final soldier in optionalSoldiers)
                SoldierSelectionCard(
                  soldier: soldier,
                  isSelected: _isSoldierSelected(soldier.id),
                  onTap: () => _toggleSelection(soldier.id),
                ),
            ],
            if (allSoldiers.isEmpty)
              AppText.body(
                'No companions available. Create habits to recruit companions.',
                colorType: AppColorType.textLight,
              ),
            const SizedBox(height: AppSpacing.md),
            _buildStartButton(),
          ],
        );
      },
    );
  }

  Widget _buildStartButton() {
    return AppButton.largePrimary(
      text: 'Start Battle ($_selectedCount/$_maxSlots)',
      icon: Icons.play_arrow_rounded,
      fullWidth: true,
      disabled: _selectedCount == 0,
      onPressed: _startBattle,
    );
  }
}
