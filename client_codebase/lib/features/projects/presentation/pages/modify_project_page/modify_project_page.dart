import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/ui/pages/loading_page.dart';
import 'package:scope/app/ui/pages/not_found_page.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/projects/domain/usecases/dto/project_creation_dto.dart';
import 'package:scope/features/projects/domain/usecases/dto/project_update_dto.dart';
import 'package:scope/features/projects/presentation/global_bloc/project_bloc.dart';
import 'package:scope/features/projects/presentation/modals/delete_project_modal.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class ModifyProjectPage extends StatefulWidget {
  const ModifyProjectPage({super.key, this.projectId});

  final String? projectId;

  @override
  State<ModifyProjectPage> createState() => _ModifyProjectPageState();
}

class _ModifyProjectPageState extends State<ModifyProjectPage> {
  late final FormGroup _form;
  bool _formSeeded = false;

  static const String _nameFieldKey = 'name_field';
  static const String _descriptionFieldKey = 'description_field';

  bool get isEditMode => widget.projectId != null;

  @override
  void initState() {
    super.initState();

    _form = FormGroup({
      _nameFieldKey: FormControl<String>(
        value: '',
        validators: [Validators.required, Validators.maxLength(50)],
      ),
      _descriptionFieldKey: FormControl<String>(
        value: '',
        validators: [Validators.maxLength(200)],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!isEditMode) return;

      // the listener misses the initial loaded state, seed from it directly
      final state = context.read<ProjectBloc>().state;
      _trySeedForm(state);
    });
  }

  void _trySeedForm(ProjectBlocState state) {
    if (_formSeeded || !isEditMode) return;
    final project = state.allProjects.firstWhereOrNull(
      (item) => item.id == widget.projectId,
    );
    if (project == null) return;
    _form.control(_nameFieldKey).value = project.name;
    _form.control(_descriptionFieldKey).value = project.description;
    _formSeeded = true;
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _onSubmit(Project? existingProject) {
    if (!_form.valid) {
      _form.markAllAsTouched();
      return;
    }

    final name = _form.control(_nameFieldKey).value as String;
    final description =
        _form.control(_descriptionFieldKey).value as String? ?? '';

    if (isEditMode && existingProject != null) {
      final dto = ProjectUpdateDto(
        project: existingProject,
        name: name,
        description: description,
      );
      context.read<ProjectBloc>().add(
        ProjectBlocEvent.updateProject(dto),
      );
    } else {
      final dto = ProjectCreationDto(
        name: name,
        description: description,
      );
      context.read<ProjectBloc>().add(
        ProjectBlocEvent.createProject(dto),
      );
    }

    context.pop();
  }

  Future<void> _onDelete(Project project) async {
    await showDeleteProjectModal(context, project);
    if (!mounted) return;
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    if (!isEditMode) {
      return _buildPageContent(null);
    }

    return BlocConsumer<ProjectBloc, ProjectBlocState>(
      listenWhen: (previous, current) => !_formSeeded,
      listener: (context, state) => _trySeedForm(state),
      builder: (context, projectState) {
        if (projectState.status == ProjectBlocStatus.loading) {
          return const LoadingPage();
        }
        final project = projectState.allProjects.firstWhereOrNull(
          (item) => item.id == widget.projectId,
        );
        if (project == null) {
          return const NotFoundPage(message: 'Project not found');
        }

        return _buildPageContent(project);
      },
    );
  }

  Widget _buildPageContent(Project? existingProject) {
    return PageRoot(
      title: isEditMode ? 'Edit Project' : 'Create Project',
      smallAppBar: true,
      actions: [
        if (isEditMode && existingProject != null)
          AppIconButton(
            iconColor: AppColorType.error,
            icon: Icons.delete_outline_rounded,
            size: AppSpacing.lg,
            onPressed: () => _onDelete(existingProject),
          ),
      ],

      body: SingleChildScrollView(
        padding: const EdgeInsets.only(top: AppSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText.body(
              isEditMode
                  ? 'Update your project details below.'
                  : 'Organize your tasks with projects',
              colorType: AppColorType.textLight,
              boldText: true,
            ),
            const SizedBox(height: AppSpacing.xxs),
            AppText.medium(
              isEditMode
                  ? 'Changes will sync across your devices automatically.'
                  : 'Group related tasks together under a project.',
              colorType: AppColorType.textDark,
            ),
            const SizedBox(height: AppSpacing.md),
            AppContainer(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: ReactiveForm(
                formGroup: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppSpacing.sm),
                    _buildNameField(),
                    const SizedBox(height: AppSpacing.md),
                    _buildDescriptionField(),
                    const SizedBox(height: AppSpacing.md),
                    _buildSubmitButton(existingProject),
                    const SizedBox(height: AppSpacing.sm),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  Widget _buildNameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(icon: Icons.label_outline, label: 'Project name'),
        const SizedBox(height: AppSpacing.sm),
        ReactiveAppTextField(
          formControlName: _nameFieldKey,
          labelText: 'Enter project name',
          validationMessages: {
            ValidationMessage.required: (_) => 'Project name is required',
            ValidationMessage.maxLength: (_) =>
                'Name must be 50 characters or less',
          },
        ),
      ],
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(
          icon: Icons.notes_rounded,
          label: 'Description',
        ),
        const SizedBox(height: AppSpacing.sm),
        ReactiveAppTextField(
          formControlName: _descriptionFieldKey,
          labelText: 'Enter project description (optional)',
          minLines: 3,
          maxLines: 6,
          validationMessages: {
            ValidationMessage.maxLength: (_) =>
                'Description must be 200 characters or less',
          },
        ),
      ],
    );
  }

  Widget _buildFieldLabel({required IconData icon, required String label}) {
    return Row(
      children: [
        AppIcon(
          icon: icon,
          color: AppColorType.primary,
          size: AppSpacing.md,
        ),
        const SizedBox(width: AppSpacing.sm),
        AppText.body(
          label,
          colorType: AppColorType.textLight,
          boldText: true,
        ),
      ],
    );
  }

  Widget _buildSubmitButton(Project? existingProject) {
    return ReactiveFormConsumer(
      builder: (context, form, child) {
        return AppButton.largePrimary(
          text: isEditMode ? 'Save Changes' : 'Create Project',
          fullWidth: true,
          disabled: form.invalid,
          onPressed: () => _onSubmit(existingProject),
        );
      },
    );
  }
}
