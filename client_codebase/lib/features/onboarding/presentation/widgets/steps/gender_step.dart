import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/onboarding/presentation/pages/onboarding_page/bloc/onboarding_bloc.dart';
import 'package:scope/features/onboarding/presentation/widgets/onboarding_step_template.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_design/scope_design.dart';

class GenderStep extends StatefulWidget {
  const GenderStep({super.key});

  @override
  State<GenderStep> createState() => _GenderStepState();
}

class _GenderStepState extends State<GenderStep> {
  static const List<OnboardingGender> _genderOptions = OnboardingGender.values;

  static const Map<OnboardingGender, String> _genderLabels = {
    OnboardingGender.male: 'Male',
    OnboardingGender.female: 'Female',
    OnboardingGender.other: 'Other',
  };

  late final FixedExtentScrollController _scrollController;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _scrollController = FixedExtentScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _initFromState(OnboardingBlocState state) {
    if (_initialized) {
      return;
    }
    _initialized = true;

    final gender = state.gender;
    if (gender != null) {
      final index = _genderOptions.indexOf(gender);
      if (index >= 0) {
        _scrollController.jumpToItem(index);
      }
    } else {
      context.read<OnboardingBloc>().add(
        OnboardingBlocEvent.setGender(_genderOptions.first),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnboardingBloc, OnboardingBlocState>(
      listenWhen: (prev, curr) => !_initialized,
      listener: (context, state) => _initFromState(state),
      buildWhen: (prev, curr) => prev.gender != curr.gender,
      builder: (context, state) {
        _initFromState(state);

        return OnboardingStepTemplate(
          imagePath: 'lib/app/assets/images/decorations/shield.png',
          imageSize: 150,
          title: 'What is your gender?',
          subtitle:
              'This information may help us give you better recommendations.',
          content: SizedBox(
            height: 180,
            child: CupertinoTheme(
              data: CupertinoThemeData(
                textTheme: CupertinoTextThemeData(
                  pickerTextStyle: TextStyle(
                    fontSize: 22,
                    color: Theme.of(context).extension<AppColors>()!.getColor(
                      AppColorType.textPrimary,
                    ),
                  ),
                ),
              ),
              child: CupertinoPicker(
                scrollController: _scrollController,
                itemExtent: 44,
                onSelectedItemChanged: (index) {
                  context.read<OnboardingBloc>().add(
                    OnboardingBlocEvent.setGender(_genderOptions[index]),
                  );
                },
                children: _genderOptions.map((gender) {
                  return Center(
                    child: AppText.medium(
                      _genderLabels[gender],
                      noPadding: true,
                    ),
                  );
                }).toList(),
              ),
            ),
          ).animate().fade(delay: 200.ms, duration: 500.ms),
        );
      },
    );
  }
}
