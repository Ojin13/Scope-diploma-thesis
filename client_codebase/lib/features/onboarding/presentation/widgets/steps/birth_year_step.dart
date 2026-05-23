import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/onboarding/presentation/pages/onboarding_page/bloc/onboarding_bloc.dart';
import 'package:scope/features/onboarding/presentation/widgets/onboarding_step_template.dart';
import 'package:scope_design/scope_design.dart';

class BirthYearStep extends StatefulWidget {
  const BirthYearStep({super.key});

  @override
  State<BirthYearStep> createState() => _BirthYearStepState();
}

class _BirthYearStepState extends State<BirthYearStep> {
  static const _minYear = 1930;
  static final int _maxYear = DateTime.now().year;
  static final List<int> _years = List.generate(
    _maxYear - _minYear + 1,
    (index) => _maxYear - index,
  );

  static final int _defaultYear = DateTime.now().year - 20;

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

    final birthYear = state.birthYear ?? _defaultYear;
    final index = _years.indexOf(birthYear);
    if (index >= 0) {
      _scrollController.jumpToItem(index);
    }

    if (state.birthYear == null) {
      context.read<OnboardingBloc>().add(
        OnboardingBlocEvent.setBirthYear(_defaultYear),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnboardingBloc, OnboardingBlocState>(
      listenWhen: (prev, curr) => !_initialized,
      listener: (context, state) => _initFromState(state),
      buildWhen: (prev, curr) => prev.birthYear != curr.birthYear,
      builder: (context, state) {
        _initFromState(state);

        return OnboardingStepTemplate(
          imagePath: 'lib/app/assets/images/decorations/tree.png',
          imageSize: 150,
          title: 'What year were you born?',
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
                    OnboardingBlocEvent.setBirthYear(_years[index]),
                  );
                },
                children: _years.map((year) {
                  return Center(
                    child: AppText.medium(
                      year.toString(),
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
