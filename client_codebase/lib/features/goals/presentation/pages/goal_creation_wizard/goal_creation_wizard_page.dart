import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/services/goal_facade.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/goals/presentation/mixins/celebration_navigation_mixin.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/bloc/goal_creation_wizard_bloc.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/steps/goal_commitment_step.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/steps/goal_idea_step.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/steps/goal_milestones_step.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/steps/goal_motivation_step.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/steps/goal_outcome_step.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/steps/goal_reflection_step.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/steps/goal_time_horizon_step.dart';
import 'package:scope/features/goals/presentation/widgets/quest_begins_overlay.dart';
import 'package:scope/features/notification/domain/usecases/request_notification_permission_usecase.dart';
import 'package:scope_design/scope_design.dart';

class GoalCreationWizardPage extends StatefulWidget {
  const GoalCreationWizardPage({super.key});

  @override
  State<GoalCreationWizardPage> createState() => _GoalCreationWizardPageState();
}

class _GoalCreationWizardPageState extends State<GoalCreationWizardPage>
    with CelebrationNavigationMixin {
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

  Future<bool> _showMilestoneResetWarning(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => BaseModal(
        title: 'Reset milestones?',
        content: AppText.body(
          'Changing the time horizon will reset your milestones. Continue?',
        ),
        showCloseButton: false,
        actions: [
          AppButton.text(
            text: 'Cancel',
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton.text(
            text: 'Continue',
            onPressed: () => Navigator.of(dialogContext).pop(true),
            textColor: AppColorType.error,
          ),
        ],
      ),
    );
    return result ?? false;
  }

  Future<bool> _showExitConfirmation(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => BaseModal(
        title: 'Leave wizard?',
        content: AppText.body(
          'Are you sure you want to leave? Your progress will be lost.',
        ),
        showCloseButton: false,
        actions: [
          AppButton.text(
            text: 'Cancel',
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton.text(
            text: 'Leave',
            onPressed: () => Navigator.of(dialogContext).pop(true),
            textColor: AppColorType.error,
          ),
        ],
      ),
    );
    return result ?? false;
  }

  bool _isNextEnabled(GoalCreationWizardState state) {
    switch (state.currentPage) {
      case 0:
        return state.goalName.trim().isNotEmpty;
      case 1:
      case 2:
        return true;
      case 3:
        return state.startDate != null && state.deadline != null;
      case 4:
        return state.milestonesGenerated &&
            state.milestoneSlots
                .where((slot) => !slot.isRemoved)
                .every((slot) => slot.customName.trim().isNotEmpty);
      case 5:
        return true;
      case 6:
        return state.status != GoalCreationWizardStatus.submitting;
      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GoalCreationWizardBloc(
        getIt<GoalFacade>(),
        getIt<RequestNotificationPermissionUseCase>(),
      ),
      child: BlocListener<GoalBloc, GoalBlocState>(
        listenWhen: (previous, current) =>
            pendingGoalNavigation != null &&
            current.allGoals.findById(pendingGoalNavigation!) != null,
        listener: (context, state) {
          navigatePendingGoalIfReady();
        },
        child: BlocConsumer<GoalCreationWizardBloc, GoalCreationWizardState>(
          listenWhen: (prev, curr) =>
              prev.currentPage != curr.currentPage ||
              prev.status != curr.status,
          listener: (context, state) {
            if (state.currentPage != (_pageController.page?.round() ?? 0)) {
              _animateToPage(state.currentPage);
            }

            if (state.status == GoalCreationWizardStatus.success &&
                state.createdGoalId != null) {
              showCelebrationThenNavigate(state.createdGoalId!);
            }

            if (state.status == GoalCreationWizardStatus.error) {
              getIt<SnackBarService>().showSnackBar(
                message: 'Failed to create goal. Please try again.',
                type: SnackBarType.error,
              );
            }
          },
          builder: (context, state) {
            return PopScope(
              canPop: false,
              onPopInvokedWithResult: (didPop, result) async {
                if (didPop) {
                  return;
                }
                final shouldPop = await _showExitConfirmation(context);
                if (shouldPop && context.mounted) {
                  context.pop();
                }
              },

              child: PageRoot(
                noAppBar: true,
                body: SafeArea(
                  child: Stack(
                    children: [
                      AnimatedOpacity(
                        opacity: showCelebration ? 0.0 : 1.0,
                        duration: const Duration(milliseconds: 400),
                        child: Column(
                          children: [
                            const SizedBox(height: AppSpacing.sm),

                            Row(
                              children: [
                                Expanded(
                                  child: WizardProgressIndicator(
                                    currentStep: state.currentPage,
                                    totalSteps: state.totalPages,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                IconButton(
                                  icon: const Icon(Icons.close, size: 22),
                                  onPressed: () async {
                                    final shouldLeave =
                                        await _showExitConfirmation(context);
                                    if (shouldLeave && context.mounted) {
                                      context.pop();
                                    }
                                  },
                                  constraints: const BoxConstraints(),
                                  padding: const EdgeInsets.all(AppSpacing.xs),
                                ),
                              ],
                            ),

                            const SizedBox(height: AppSpacing.md),

                            Expanded(
                              child: PageView(
                                controller: _pageController,
                                physics: const NeverScrollableScrollPhysics(),
                                children: const [
                                  GoalIdeaStep(),
                                  GoalMotivationStep(),
                                  GoalOutcomeStep(),
                                  GoalTimeHorizonStep(),
                                  GoalMilestonesStep(),
                                  GoalReflectionStep(),
                                  GoalCommitmentStep(),
                                ],
                              ),
                            ),

                            WizardNavigationButtons(
                              currentPage: state.currentPage,
                              totalPages: state.totalPages,
                              lastPageButtonText: 'Begin Quest',
                              isNextEnabled: _isNextEnabled(state),
                              isSubmitting:
                                  state.status ==
                                  GoalCreationWizardStatus.submitting,
                              onNext: () {
                                if (state.currentPage == state.totalPages - 1) {
                                  context.read<GoalCreationWizardBloc>().add(
                                    const GoalCreationWizardEvent.submitGoal(),
                                  );
                                } else {
                                  context.read<GoalCreationWizardBloc>().add(
                                    const GoalCreationWizardEvent.nextPage(),
                                  );
                                }
                              },
                              onBack: () async {
                                if (state.currentPage == 4 &&
                                    state.milestonesGenerated) {
                                  final confirmed =
                                      await _showMilestoneResetWarning(
                                        context,
                                      );
                                  if (!confirmed || !context.mounted) {
                                    return;
                                  }
                                }
                                if (context.mounted) {
                                  context.read<GoalCreationWizardBloc>().add(
                                    const GoalCreationWizardEvent.previousPage(),
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      ),

                      if (showCelebration)
                        QuestBeginsOverlay(goalName: state.goalName),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
