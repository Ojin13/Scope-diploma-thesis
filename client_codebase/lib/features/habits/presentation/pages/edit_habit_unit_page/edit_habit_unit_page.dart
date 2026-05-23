import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/app/ui/pages/loading_page.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_unit_update_dto.dart';
import 'package:scope/features/habits/presentation/global_bloc/custom_habit_unit_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class EditHabitUnitPage extends StatefulWidget {
  const EditHabitUnitPage({required this.unitId, super.key});
  final String unitId;

  @override
  State<EditHabitUnitPage> createState() => _EditHabitUnitPageState();
}

class _EditHabitUnitPageState extends State<EditHabitUnitPage> {
  late final FormGroup _form;
  bool _formSeeded = false;

  static const String _nameFieldKey = 'name_field';

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _nameFieldKey: FormControl<String>(
        value: '',
        validators: [Validators.required, Validators.maxLength(25)],
      ),
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CustomHabitUnitBloc, CustomHabitUnitBlocState>(
      listenWhen: (previous, current) => !_formSeeded,
      listener: (context, state) {
        final unit = state.customUnits.firstWhereOrNull(
          (item) => item.id == widget.unitId,
        );
        if (unit != null) {
          _form.control(_nameFieldKey).value = unit.name;
          context.read<CustomHabitUnitBloc>().add(
            CustomHabitUnitBlocEvent.watchHabitsUsingUnit(unit.id),
          );
          _formSeeded = true;
        }
      },
      builder: (context, state) {
        final unit = state.customUnits.firstWhereOrNull(
          (item) => item.id == widget.unitId,
        );

        if (unit == null) {
          return const LoadingPage();
        }

        return PageRoot(
          title: 'Edit custom habit unit',
          smallAppBar: true,
          body: _buildBody(context, state, unit),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    CustomHabitUnitBlocState state,
    HabitUnit unit,
  ) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppContainer(
            backgroundColor: AppColorType.container,
            padding: const EdgeInsets.only(
              top: AppSpacing.md,
              bottom: AppSpacing.md,
              left: AppSpacing.sm,
              right: AppSpacing.sm,
            ),
            child: ReactiveForm(
              formGroup: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildNameField(),
                  const SizedBox(height: AppSpacing.sm),
                  AppText.medium(
                    "Custom units currently don't support conversion to other existing units..",
                    colorType: AppColorType.textLight,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  _buildSubmitButton(context, state),
                  const SizedBox(height: AppSpacing.sm),
                  AppButton.largeDelete(
                    fullWidth: true,
                    tallButton: true,
                    onPressed: () =>
                        _showDeleteConfirmationDialog(context, unit),
                    icon: Icons.delete_rounded,
                    text: 'Delete unit',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          _buildHabitsUsingUnitList(context, state),
        ],
      ),
    );
  }

  Widget _buildHabitsUsingUnitList(
    BuildContext context,
    CustomHabitUnitBlocState state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          'Habits currently using this unit:',
          colorType: AppColorType.textPrimary,
          boldText: true,
        ),
        const SizedBox(height: AppSpacing.sm),
        if (state.habitsUsingSelectedCustomUnit.isEmpty)
          AppText.medium(
            'No habits are currently using this unit.',
            colorType: AppColorType.textLight,
          )
        else
          ...state.habitsUsingSelectedCustomUnit.asMap().entries.map(
            (entry) => _buildHabitNameItem(context, entry.value, entry.key + 1),
          ),
      ],
    );
  }

  Widget _buildHabitNameItem(
    BuildContext context,
    String habitName,
    int index,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          '',
          colorType: AppColorType.textLight,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          textSpan: TextSpan(
            children: [
              TextSpan(
                text: '$index. ',
                style: AppTextStyles.body.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(
                    context,
                  ).extension<AppColors>()?.getColor(AppColorType.primary),
                ),
              ),
              TextSpan(text: habitName),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
      ],
    );
  }

  Future<void> _showDeleteConfirmationDialog(
    BuildContext context,
    HabitUnit unit,
  ) async {
    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: 'Delete custom unit?',
        content: AppText.body(
          'Are you sure you want to delete "${unit.name}"?',
          colorType: AppColorType.textDark,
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
      ),
    );

    if ((confirmed ?? false) && context.mounted) {
      context.read<CustomHabitUnitBloc>().add(
        CustomHabitUnitBlocEvent.deleteHabitUnit(unit),
      );
    }
  }

  Widget _buildNameField() {
    return ReactiveAppTextField(
      formControlName: _nameFieldKey,
      validationMessages: {
        ValidationMessage.required: (_) => 'Unit name is required',
        ValidationMessage.maxLength: (_) =>
            'Unit name cannot be longer than 25 characters',
      },
      labelText: 'Unit name',
    );
  }

  Widget _buildSubmitButton(
    BuildContext context,
    CustomHabitUnitBlocState state,
  ) {
    return AppButton.largePrimary(
      fullWidth: true,
      tallButton: true,
      icon: Icons.edit_rounded,
      text: 'Rename unit',
      onPressed: () => _submitForm(context),
    );
  }

  void _submitForm(BuildContext context) {
    _form.markAllAsTouched();

    if (!_form.valid) {
      return;
    }

    final name = _form.control(_nameFieldKey).value as String;
    final dto = HabitUnitUpdateDto(id: widget.unitId, name: name);

    context.read<CustomHabitUnitBloc>().add(
      CustomHabitUnitBlocEvent.updateHabitUnit(dto),
    );

    context.pop();
  }
}
