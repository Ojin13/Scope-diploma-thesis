import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/onboarding/presentation/pages/onboarding_page/bloc/onboarding_bloc.dart';
import 'package:scope/features/onboarding/presentation/widgets/onboarding_step_template.dart';
import 'package:scope/features/onboarding/presentation/widgets/selectable_option_card.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_design/scope_design.dart';

class FocusAreasStep extends StatelessWidget {
  const FocusAreasStep({super.key});

  static const List<RealLifeStatType> _statOptions = RealLifeStatType.values;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingBloc, OnboardingBlocState>(
      buildWhen: (prev, curr) => prev.focusAreas != curr.focusAreas,
      builder: (context, state) {
        return OnboardingStepTemplate(
          imageSize: 180,
          imagePath: 'lib/app/assets/images/decorations/books.png',
          title: 'What do you want to improve?',
          subtitle: 'Select one or more areas to focus on',
          content: Column(
            children: _statOptions.asMap().entries.map((entry) {
              final index = entry.key;
              final stat = entry.value;
              final isSelected = state.focusAreas.contains(stat);

              return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: SelectableOptionCard(
                      icon: stat.icon,
                      label: stat.displayName,
                      description: stat.description,
                      isSelected: isSelected,
                      onTap: () {
                        context.read<OnboardingBloc>().add(
                          OnboardingBlocEvent.toggleFocusArea(stat),
                        );
                      },
                    ),
                  )
                  .animate()
                  .fade(
                    delay: (120 * index).ms,
                    duration: 400.ms,
                  )
                  .slideX(
                    begin: 0.15,
                    delay: (120 * index).ms,
                    duration: 400.ms,
                  );
            }).toList(),
          ),
        );
      },
    );
  }
}
