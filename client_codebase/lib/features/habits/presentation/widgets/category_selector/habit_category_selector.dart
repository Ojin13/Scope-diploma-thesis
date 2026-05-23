import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope/features/habits/presentation/widgets/category_selector/bloc/habit_categories_bloc.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class HabitCategorySelector extends StatelessWidget {
  const HabitCategorySelector({
    required this.formControlName,
    super.key,
    this.selectedCategory,
    this.isBadHabit = false,
    this.includeNoneOption = false,
    this.showErrorText = true,
    this.enableSelection = true,
  });

  final HabitCategoryType? selectedCategory;
  final bool isBadHabit;
  final bool includeNoneOption;
  final String formControlName;
  final bool showErrorText;

  final bool enableSelection;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HabitCategoriesBloc>(),
      child: BlocBuilder<HabitCategoriesBloc, List<HabitCategoryType>>(
        builder: (context, state) {
          final filteredCategories = state
              .where(
                (c) => isBadHabit ? c.isDemonCategory : c.isGoodHabitCategory,
              )
              .toList();
          return ReactiveAppDropdownSelect<HabitCategoryType?>(
            formControlName: formControlName,
            hintText: 'category',
            enabled: enableSelection,
            includeNoneOption: includeNoneOption,
            showErrorText: showErrorText,
            validationMessages: {
              ValidationMessage.required: (_) => 'Category is required',
            },
            items: filteredCategories
                .map(
                  (category) => SelectItem<HabitCategoryType?>(
                    value: category,
                    label: category.displayName,
                  ),
                )
                .toList(),
          );
        },
      ),
    );
  }
}
