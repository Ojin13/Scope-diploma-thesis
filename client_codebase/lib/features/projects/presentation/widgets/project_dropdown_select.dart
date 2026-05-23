import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/projects/domain/models/project_selection.dart';
import 'package:scope/features/projects/presentation/global_bloc/project_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

const kAllProjects = 'all';
const kPersonal = 'personal';
// keeps goal ids from colliding with project ids in the dropdown value space
const kGoalPrefix = 'goal:';

class ProjectDropdownSelect extends StatelessWidget {
  const ProjectDropdownSelect({
    super.key,
    this.onSettingsTap,
  });

  // null hides the settings icon
  final VoidCallback? onSettingsTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProjectBloc, ProjectBlocState>(
      builder: (context, projectState) {
        return BlocBuilder<GoalBloc, GoalBlocState>(
          builder: (context, goalState) {
            final incompleteGoals = goalState.allGoals
                .where(
                  (goal) => !goal.isCompleted && goal.parentGoal == null,
                )
                .toList();

            // fall back to All if the selected goal got completed or deleted
            final selection = projectState.selection;
            if (selection is GoalSelection &&
                !incompleteGoals.any((g) => g.id == selection.goal.id)) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                context.read<ProjectBloc>().add(
                  const ProjectBlocEvent.changeSelection(
                    ProjectSelection.all(),
                  ),
                );
              });
            }

            final items = [
              SelectItem<String>(value: kAllProjects, label: 'All Projects'),
              SelectItem<String>(value: kPersonal, label: 'Personal'),
              ...projectState.allProjects.map(
                (project) => SelectItem<String>(
                  value: project.id,
                  label: project.name,
                ),
              ),
              ...incompleteGoals.map(
                (goal) => SelectItem<String>(
                  value: '$kGoalPrefix${goal.id}',
                  label: goal.name,
                ),
              ),
            ];

            final selectedValue = switch (projectState.selection) {
              AllProjects() => kAllProjects,
              PersonalProject() => kPersonal,
              CustomProject(:final project) => project.id,
              GoalSelection(:final goal) => '$kGoalPrefix${goal.id}',
            };

            // 2 accounts for All and Personal entries before the projects
            final goalSectionStartIndex = 2 + projectState.allProjects.length;

            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: SizedBox(
                    height: 32,
                    child: _ProjectDropdownButton(
                      items: items,
                      selectedValue: selectedValue,
                      goalSectionStartIndex: incompleteGoals.isNotEmpty
                          ? goalSectionStartIndex
                          : null,
                      onValueChanged: (value) {
                        if (value == null) return;
                        final ProjectSelection newSelection;

                        if (value == kAllProjects) {
                          newSelection = const ProjectSelection.all();
                        } else if (value == kPersonal) {
                          newSelection = const ProjectSelection.personal();
                        } else if (value.startsWith(kGoalPrefix)) {
                          final goalId = value.substring(kGoalPrefix.length);
                          final goal = incompleteGoals.firstWhere(
                            (g) => g.id == goalId,
                          );
                          newSelection = ProjectSelection.goal(goal);
                        } else {
                          newSelection = ProjectSelection.custom(
                            projectState.allProjects.firstWhere(
                              (p) => p.id == value,
                            ),
                          );
                        }

                        context.read<ProjectBloc>().add(
                          ProjectBlocEvent.changeSelection(newSelection),
                        );
                      },
                    ),
                  ),
                ),
                if (onSettingsTap != null) ...[
                  const SizedBox(width: AppSpacing.xs),
                  GestureDetector(
                    onTap: onSettingsTap,
                    child: const AppIcon(
                      icon: Icons.settings_outlined,
                      size: 18,
                      color: AppColorType.textLight,
                    ),
                  ),
                ],
              ],
            );
          },
        );
      },
    );
  }
}

class _ProjectDropdownButton extends StatefulWidget {
  const _ProjectDropdownButton({
    required this.items,
    required this.selectedValue,
    required this.onValueChanged,
    this.goalSectionStartIndex,
  });

  final List<SelectItem<String>> items;
  final String selectedValue;
  final ValueChanged<String?> onValueChanged;

  // a divider is rendered before this index, null means no divider
  final int? goalSectionStartIndex;

  @override
  State<_ProjectDropdownButton> createState() => _ProjectDropdownButtonState();
}

class _ProjectDropdownButtonState extends State<_ProjectDropdownButton> {
  bool _isOpen = false;

  @override
  Widget build(BuildContext context) {
    final selectedItem = widget.items.firstWhere(
      (item) => item.value == widget.selectedValue,
      orElse: () => widget.items.first,
    );

    return PopupMenuButton<String>(
      onSelected: widget.onValueChanged,
      onOpened: () => setState(() => _isOpen = true),
      onCanceled: () => setState(() => _isOpen = false),
      offset: const Offset(0, AppSpacing.xl),
      color: Theme.of(
        context,
      ).extension<AppColors>()?.getColor(AppColorType.inputColor),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.smallRadius),
      ),
      itemBuilder: (context) {
        final menuItems = <PopupMenuEntry<String>>[];

        for (var i = 0; i < widget.items.length; i++) {
          if (i == widget.goalSectionStartIndex) {
            menuItems
              ..add(const PopupMenuDivider(height: AppSpacing.sm))
              ..add(
                PopupMenuItem<String>(
                  enabled: false,
                  height: 32,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                  ),
                  child: AppText.small(
                    'Goals',
                    colorType: AppColorType.textLight,
                  ),
                ),
              );
          }

          final item = widget.items[i];
          final isSelected = item.value == widget.selectedValue;
          menuItems.add(
            PopupMenuItem<String>(
              height: 42,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
              ),
              value: item.value,
              child: Row(
                children: [
                  Expanded(
                    child: AppText.body(
                      item.label,
                      colorType: isSelected
                          ? AppColorType.primary
                          : AppColorType.textPrimary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (isSelected) ...[
                    const SizedBox(width: AppSpacing.sm),
                    const AppIcon(
                      icon: Icons.check,
                      size: 18,
                      color: AppColorType.primary,
                    ),
                  ],
                ],
              ),
            ),
          );
        }

        return menuItems;
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: AppText.body(
              selectedItem.label,
              colorType: AppColorType.textLight,
              maxLines: 1,
              overflow: TextOverflow.fade,
              softWrap: false,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          AnimatedRotation(
            turns: _isOpen ? 0.25 : 0,
            duration: const Duration(milliseconds: 150),
            child: const AppIcon(
              icon: Icons.chevron_right_rounded,
              color: AppColorType.textLight,
            ),
          ),
        ],
      ),
    );
  }
}
