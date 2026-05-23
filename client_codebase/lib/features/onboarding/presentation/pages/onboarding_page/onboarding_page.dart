import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/auth/presentation/widgets/auth_form_content.dart';
import 'package:scope/features/onboarding/domain/services/onboarding_facade.dart';
import 'package:scope/features/onboarding/presentation/pages/onboarding_page/bloc/onboarding_bloc.dart';
import 'package:scope/features/onboarding/presentation/widgets/onboarding_navigation_buttons.dart';
import 'package:scope/features/onboarding/presentation/widgets/onboarding_progress_indicator.dart';
import 'package:scope/features/onboarding/presentation/widgets/steps/birth_year_step.dart';
import 'package:scope/features/onboarding/presentation/widgets/steps/experience_level_step.dart';
import 'package:scope/features/onboarding/presentation/widgets/steps/focus_areas_step.dart';
import 'package:scope/features/onboarding/presentation/widgets/steps/gender_step.dart';
import 'package:scope/features/onboarding/presentation/widgets/steps/welcome_step.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _animateToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingBloc(
        onboardingFacade: getIt<OnboardingFacade>(),
      ),
      child: MultiBlocListener(
        listeners: [
          BlocListener<OnboardingBloc, OnboardingBlocState>(
            listenWhen: (prev, curr) => prev.currentPage != curr.currentPage,
            listener: (context, state) {
              _animateToPage(state.currentPage);
            },
          ),
          BlocListener<AuthBloc, AuthBlocState>(
            listenWhen: (prev, curr) =>
                prev.currentUser == null && curr.currentUser != null,
            listener: (context, _) {
              context.read<OnboardingBloc>().add(
                const OnboardingBlocEvent.completeOnboarding(),
              );
              const AvatarClassSelectionRoute().push<void>(context);
            },
          ),
        ],
        child: PageRoot(
          noAppBar: true,
          includePadding: false,
          body: BlocBuilder<OnboardingBloc, OnboardingBlocState>(
            builder: (context, state) {
              final isOnAuthPage =
                  state.currentPage == OnboardingBloc.accountCreationPageIndex;
              return SafeArea(
                bottom: false,
                top: !isOnAuthPage,
                child: Column(
                  children: [
                    if (state.currentPage > 0 &&
                        state.currentPage <
                            OnboardingBloc.accountCreationPageIndex)
                      OnboardingProgressIndicator(
                        currentStep: state.currentPage - 1,
                        totalSteps: OnboardingBloc.profilingStepCount - 1,
                      ),

                    Expanded(
                      child: PageView(
                        controller: _pageController,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          const WelcomeStep(),
                          const FocusAreasStep(),
                          const ExperienceLevelStep(),
                          const GenderStep(),
                          const BirthYearStep(),
                          AuthFormContent(
                            onForgotPassword: () {
                              const ForgotPasswordRoute().push<void>(context);
                            },
                          ),
                        ],
                      ),
                    ),

                    OnboardingNavigationButtons(
                      currentPage: state.currentPage,
                      totalPages: state.totalPages,
                      isNextEnabled: _isNextEnabled(state),
                      onNext: () {
                        context.read<OnboardingBloc>().add(
                          const OnboardingBlocEvent.nextPage(),
                        );
                      },
                      onBack: () {
                        context.read<OnboardingBloc>().add(
                          const OnboardingBlocEvent.previousPage(),
                        );
                      },
                      onSkip: () {
                        context.read<OnboardingBloc>().add(
                          const OnboardingBlocEvent.skipToAccountCreation(),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  bool _isNextEnabled(OnboardingBlocState state) {
    switch (state.currentPage) {
      case 2:
        return state.experienceLevel != null;
      default:
        return true;
    }
  }
}
