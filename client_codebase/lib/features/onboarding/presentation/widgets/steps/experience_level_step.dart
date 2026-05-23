import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/onboarding/presentation/pages/onboarding_page/bloc/onboarding_bloc.dart';
import 'package:scope/features/onboarding/presentation/widgets/onboarding_step_template.dart';
import 'package:scope/features/onboarding/presentation/widgets/selectable_option_card.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_design/scope_design.dart';

class ExperienceLevelStep extends StatelessWidget {
  const ExperienceLevelStep({super.key});

  static const _experienceOptions = [
    _ExperienceOption(
      level: OnboardingExperienceLevel.beginner,
      label: 'Beginner',
      description:
          "I'm just getting started. I never used any habit-building apps before.",
      icon: Icons.eco_rounded,
      color: AppColorType.primary,
    ),
    _ExperienceOption(
      level: OnboardingExperienceLevel.intermediate,
      label: 'Intermediate',
      description:
          "I've used some habit-building apps before but I struggle to stay consistent.",
      icon: Icons.trending_up_rounded,
      color: AppColorType.ternary,
    ),
    _ExperienceOption(
      level: OnboardingExperienceLevel.advanced,
      label: 'Advanced',
      description:
          "I'm familiar with habit-building apps and I use them regularly. I just want to try more gamified approach. ",
      icon: Icons.rocket_launch_rounded,
      color: AppColorType.secondary,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingBloc, OnboardingBlocState>(
      buildWhen: (prev, curr) => prev.experienceLevel != curr.experienceLevel,
      builder: (context, state) {
        return OnboardingStepTemplate(
          imagePath: 'lib/app/assets/images/decorations/map.png',
          imageSize: 180,
          title: 'What is your experience?',
          subtitle:
              'How familiar are you with habit-building and goal tracking apps?',
          content: Column(
            children: _experienceOptions.asMap().entries.map((entry) {
              final index = entry.key;
              final option = entry.value;
              final isSelected = state.experienceLevel == option.level;

              return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.smx),
                    child: SelectableOptionCard(
                      icon: option.icon,
                      label: option.label,
                      description: option.description,
                      isSelected: isSelected,
                      iconColor: option.color,
                      onTap: () {
                        context.read<OnboardingBloc>().add(
                          OnboardingBlocEvent.setExperienceLevel(option.level),
                        );
                      },
                    ),
                  )
                  .animate()
                  .fade(
                    delay: (150 * index).ms,
                    duration: 500.ms,
                  )
                  .slideY(
                    begin: 0.15,
                    delay: (150 * index).ms,
                    duration: 500.ms,
                  );
            }).toList(),
          ),
        );
      },
    );
  }
}

class _ExperienceOption {
  const _ExperienceOption({
    required this.level,
    required this.label,
    required this.description,
    required this.icon,
    required this.color,
  });

  final OnboardingExperienceLevel level;
  final String label;
  final String description;
  final IconData icon;
  final AppColorType color;
}
