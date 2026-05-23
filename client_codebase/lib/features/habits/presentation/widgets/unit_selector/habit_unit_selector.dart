import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/presentation/widgets/unit_selector/bloc/habit_units_bloc.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class HabitUnitSelector extends StatelessWidget {
  const HabitUnitSelector({
    required this.formControlName,
    super.key,
    this.includeNoneOption = false,
    this.showErrorText = true,
    this.allowedUnitType,
    this.allowCustomUnits = true,
    this.onlyAllowedUnit,
    this.onChange,
  });
  final bool includeNoneOption;
  final String formControlName;
  final bool showErrorText;
  final UnitType? allowedUnitType;
  final bool allowCustomUnits;
  final HabitUnit? onlyAllowedUnit;
  final ValueChanged<HabitUnit?>? onChange;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HabitUnitsBloc>(),
      child: BlocBuilder<HabitUnitsBloc, List<HabitUnit>>(
        builder: (context, state) {
          final filteredUnits =
              (allowedUnitType != null
                      ? state
                            .where(
                              (unit) =>
                                  (unit.unitType == allowedUnitType) ||
                                  (unit.unitType == UnitType.times ||
                                      (allowCustomUnits &&
                                          unit.unitType == UnitType.custom)),
                            )
                            .toList()
                      : state)
                  // Filter out template and cloned units from custom premade habits
                  .where(
                    (unit) => !unit.isTemplate && !unit.isClonedFromPremade,
                  )
                  .toList();

          return ReactiveAppDropdownSelect<HabitUnit?>(
            formControlName: formControlName,
            hintText: 'unit',
            includeNoneOption: includeNoneOption,
            showErrorText: showErrorText,
            onChange: onChange,
            validationMessages: {
              ValidationMessage.required: (_) => 'Unit is required',
            },
            items: onlyAllowedUnit != null
                ? [
                    SelectItem<HabitUnit?>(
                      value: onlyAllowedUnit,
                      label: onlyAllowedUnit!.name,
                    ),
                  ]
                : filteredUnits
                      .map(
                        (unit) => SelectItem<HabitUnit?>(
                          value: unit,
                          label: unit.name,
                        ),
                      )
                      .toList(),
          );
        },
      ),
    );
  }
}
