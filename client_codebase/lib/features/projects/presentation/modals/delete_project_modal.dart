import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/projects/domain/usecases/dto/delete_project_dto.dart';
import 'package:scope/features/projects/presentation/global_bloc/project_bloc.dart';
import 'package:scope_design/scope_design.dart';

Future<void> showDeleteProjectModal(
  BuildContext context,
  Project project,
) async {
  final deletionModeNotifier = ValueNotifier<ProjectDeletionMode>(
    ProjectDeletionMode.moveToPersonal,
  );

  final confirmed = await ModalService.showModal<bool>(
    modal: ValueListenableBuilder<ProjectDeletionMode>(
      valueListenable: deletionModeNotifier,
      builder: (context, deletionMode, _) {
        final appColors = Theme.of(context).extension<AppColors>()!;

        return BaseModal(
          showCloseButton: false,
          title: 'Delete project?',
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.body(
                'What would you like to do with tasks and journal entries in this project?',
                colorType: AppColorType.textDark,
              ),
              const SizedBox(height: AppSpacing.md),
              RadioGroup<ProjectDeletionMode>(
                groupValue: deletionMode,
                onChanged: (value) {
                  if (value != null) {
                    deletionModeNotifier.value = value;
                  }
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RadioListTile<ProjectDeletionMode>(
                      title: AppText.body(
                        'Move to Personal',
                        colorType: AppColorType.textLight,
                      ),
                      subtitle: AppText.small(
                        'Tasks and entries will be moved to your Personal project',
                        colorType: AppColorType.textDark,
                      ),
                      value: ProjectDeletionMode.moveToPersonal,
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      visualDensity: VisualDensity.compact,
                      fillColor: WidgetStateProperty.all(
                        appColors.getColor(AppColorType.primary),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    RadioListTile<ProjectDeletionMode>(
                      title: AppText.body(
                        'Delete all',
                        colorType: AppColorType.textLight,
                      ),
                      subtitle: AppText.small(
                        'All tasks and entries in this project will be deleted',
                        colorType: AppColorType.error,
                      ),
                      value: ProjectDeletionMode.deleteAll,
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      visualDensity: VisualDensity.compact,
                      fillColor: WidgetStateProperty.all(
                        appColors.getColor(AppColorType.primary),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            AppButton.text(
              text: 'Cancel',
              onPressed: () {
                context.pop(false);
              },
            ),
            AppButton.text(
              text: 'Delete',
              boldText: true,
              onPressed: () {
                context.pop(true);
              },
            ),
          ],
        );
      },
    ),
  );

  if ((confirmed ?? false) && context.mounted) {
    final dto = DeleteProjectDto(
      project: project,
      deletionMode: deletionModeNotifier.value,
    );
    context.read<ProjectBloc>().add(ProjectBlocEvent.deleteProject(dto));
  }
}
