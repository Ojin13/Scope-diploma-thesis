import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_unit_creation_dto.dart';
import 'package:scope/features/habits/presentation/global_bloc/custom_habit_unit_bloc.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class CreateHabitUnitPage extends StatefulWidget {
  const CreateHabitUnitPage({super.key});

  @override
  State<CreateHabitUnitPage> createState() => _CreateHabitUnitPageState();
}

class _CreateHabitUnitPageState extends State<CreateHabitUnitPage> {
  late final FormGroup _form;

  static const String _nameFieldKey = 'name_field';

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _nameFieldKey: FormControl<String>(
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
    return BlocBuilder<CustomHabitUnitBloc, CustomHabitUnitBlocState>(
      builder: (context, state) {
        return PageRoot(
          title: 'Create custom habit unit',
          smallAppBar: true,
          body: _buildBody(context, state),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, CustomHabitUnitBlocState state) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCreateForm(context, state),
          const SizedBox(height: AppSpacing.xl),
          _buildCustomUnitsList(context, state),
        ],
      ),
    );
  }

  Widget _buildCreateForm(
    BuildContext context,
    CustomHabitUnitBlocState state,
  ) {
    return AppContainer(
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
          ],
        ),
      ),
    );
  }

  Widget _buildCustomUnitsList(
    BuildContext context,
    CustomHabitUnitBlocState state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          'Your other custom units:',
          colorType: AppColorType.textPrimary,
          boldText: true,
        ),
        const SizedBox(height: AppSpacing.sm),
        ...state.customUnits.map((unit) => _buildUnitListItem(context, unit)),

        if (state.customUnits.isEmpty)
          AppText.medium(
            'You dont have any custom units yet.',
            colorType: AppColorType.textLight,
          ),
      ],
    );
  }

  Widget _buildUnitListItem(BuildContext context, HabitUnit unit) {
    return AppContainer(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      backgroundColor: AppColorType.containerDark,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      onTap: () {
        EditHabitUnitRoute(unitId: unit.id).push<void>(context);
      },
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.medium(
                  unit.name,
                  colorType: AppColorType.textPrimary,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const SizedBox(height: AppSpacing.xs),
                AppText.small(
                  'Created at ${unit.createdAt.toReadableDate()}',
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          AppButton.smallPrimary(
            text: 'Edit',
            backgroundColor: AppColorType.transparent,
            textColor: AppColorType.primary,
            iconColor: AppColorType.primary,
            icon: Icons.edit_rounded,
            overlayColor: AppColorType.primaryTransparent,
            smallText: true,
            boldText: false,
            onPressed: () =>
                EditHabitUnitRoute(unitId: unit.id).push<void>(context),
          ),
        ],
      ),
    );
  }

  Widget _buildNameField() {
    return ReactiveAppTextField(
      maxLines: 1,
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
      icon: Icons.add_rounded,
      text: 'Create custom unit',
      onPressed: () => _submitForm(context),
    );
  }

  Future<void> _submitForm(BuildContext context) async {
    _form.markAllAsTouched();

    if (!_form.valid) {
      return;
    }

    final name = _form.control(_nameFieldKey).value as String;
    final dto = HabitUnitCreationDto(name: name);

    context.read<CustomHabitUnitBloc>().add(
      CustomHabitUnitBlocEvent.createHabitUnit(dto),
    );

    context.pop();
  }
}
