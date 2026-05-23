import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/app/ui/pages/not_found_page.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope/features/journal/domain/services/journal_entry_facade.dart';
import 'package:scope/features/journal/presentation/pages/guided_journal_entry_page/bloc/guided_journal_entry_bloc.dart';
import 'package:scope/features/journal/presentation/pages/guided_journal_entry_page/steps/guided_question_step.dart';
import 'package:scope/features/journal/presentation/pages/guided_journal_entry_page/steps/guided_summary_step.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_design/scope_design.dart';

class GuidedJournalEntryPageParams {
  GuidedJournalEntryPageParams({
    required this.questionSet,
    required this.timePeriod,
    this.goalId,
    this.purpose,
  });
  final GuidedJournalQuestionSet questionSet;
  final TimePeriod timePeriod;
  final String? goalId;
  final JournalEntryPurpose? purpose;
}

class GuidedJournalEntryPage extends StatefulWidget {
  const GuidedJournalEntryPage({
    required this.questionSetId,
    required this.timePeriod,
    this.goalId,
    this.entryId,
    this.purpose,
    super.key,
  });

  final String questionSetId;
  final TimePeriod timePeriod;
  final String? goalId;
  final String? entryId;
  final JournalEntryPurpose? purpose;

  @override
  State<GuidedJournalEntryPage> createState() => _GuidedJournalEntryPageState();
}

class _GuidedJournalEntryPageState extends State<GuidedJournalEntryPage> {
  late final PageController _pageController;
  late final Future<Result<GuidedJournalQuestionSet>> _questionSetFuture;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _questionSetFuture = getIt<JournalEntryFacade>().getQuestionSetByIdUsecase(
      widget.questionSetId,
    );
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

  Future<bool> _showExitConfirmation(
    BuildContext context, {
    required bool isEditMode,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => BaseModal(
        title: isEditMode ? 'Discard changes?' : 'Leave journal entry?',
        content: AppText.body(
          isEditMode
              ? 'Are you sure you want to discard your changes?'
              : 'Are you sure you want to leave? Your progress will be lost.',
        ),
        showCloseButton: false,
        actions: [
          AppButton.text(
            text: 'Cancel',
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton.text(
            text: isEditMode ? 'Discard' : 'Leave',
            onPressed: () => Navigator.of(dialogContext).pop(true),
            textColor: AppColorType.error,
          ),
        ],
      ),
    );
    return result ?? false;
  }

  bool _isNextEnabled(GuidedJournalEntryBlocState state) {
    if (state.isOnSummaryStep) {
      return state.status != GuidedJournalEntryStatus.loading;
    }
    return state.currentAnswer.trim().isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Result<GuidedJournalQuestionSet>>(
      future: _questionSetFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const PageRoot(
            body: Center(
              child: AppLoader(loadingMessage: 'Loading question set...'),
            ),
          );
        }

        final result = snapshot.data;
        if (result == null || result is Failure) {
          return const NotFoundPage(
            message: 'Guided journal template not found',
          );
        }

        final questionSet = (result as Success<GuidedJournalQuestionSet>).value;

        return BlocProvider(
          create: (_) {
            final bloc = getIt<GuidedJournalEntryBloc>(
              param1: GuidedJournalEntryPageParams(
                questionSet: questionSet,
                timePeriod: widget.timePeriod,
                goalId: widget.goalId,
                purpose: widget.purpose,
              ),
            );
            if (widget.entryId != null) {
              bloc.add(
                GuidedJournalEntryBlocEvent.loadExistingEntry(
                  widget.entryId!,
                ),
              );
            }
            return bloc;
          },
          child: BlocConsumer<GuidedJournalEntryBloc, GuidedJournalEntryBlocState>(
            listenWhen: (prev, curr) =>
                prev.currentQuestionIndex != curr.currentQuestionIndex ||
                prev.status != curr.status,
            listener: (context, state) {
              if (state.currentQuestionIndex !=
                  (_pageController.page?.round() ?? 0)) {
                _animateToPage(state.currentQuestionIndex);
              }

              if (state.status == GuidedJournalEntryStatus.success &&
                  context.mounted) {
                if (!state.isEditMode && state.createdEntryId != null) {
                  JournalEntryDetailRoute(
                    entryId: state.createdEntryId!,
                  ).pushReplacement(context);
                } else if (context.canPop()) {
                  context.pop();
                }
              }

              if (state.status == GuidedJournalEntryStatus.error) {
                getIt<SnackBarService>().showSnackBar(
                  message: 'Something went wrong. Please try again.',
                  type: SnackBarType.error,
                );
              }
            },
            builder: (context, state) {
              final isSaved = state.status == GuidedJournalEntryStatus.success;
              final canPopFreely = isSaved || !state.hasUnsavedChanges;
              return PopScope(
                canPop: canPopFreely,
                onPopInvokedWithResult: (didPop, result) async {
                  if (didPop) return;
                  final shouldPop = await _showExitConfirmation(
                    context,
                    isEditMode: state.isEditMode,
                  );
                  if (shouldPop && context.mounted) {
                    context.pop();
                  }
                },
                child: PageRoot(
                  noAppBar: true,
                  body: SafeArea(
                    child: Column(
                      children: [
                        const SizedBox(height: AppSpacing.sm),

                        _buildTopBar(context, state),

                        const SizedBox(height: AppSpacing.md),

                        Expanded(
                          child: PageView(
                            controller: _pageController,
                            physics: const NeverScrollableScrollPhysics(),
                            children: [
                              ...List.generate(
                                questionSet.questions.length,
                                (i) => GuidedQuestionStep(questionIndex: i),
                              ),
                              const GuidedSummaryStep(),
                            ],
                          ),
                        ),

                        WizardNavigationButtons(
                          currentPage: state.currentQuestionIndex,
                          totalPages: state.totalSteps,
                          lastPageButtonText: 'Save',
                          isNextEnabled: _isNextEnabled(state),
                          isSubmitting:
                              state.status == GuidedJournalEntryStatus.loading,
                          onNext: () {
                            if (state.isOnSummaryStep) {
                              context.read<GuidedJournalEntryBloc>().add(
                                const GuidedJournalEntryBlocEvent.saveEntry(),
                              );
                            } else {
                              context.read<GuidedJournalEntryBloc>().add(
                                const GuidedJournalEntryBlocEvent.nextQuestion(),
                              );
                            }
                          },
                          onBack: () {
                            context.read<GuidedJournalEntryBloc>().add(
                              const GuidedJournalEntryBlocEvent.previousQuestion(),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildTopBar(
    BuildContext context,
    GuidedJournalEntryBlocState state,
  ) {
    return Row(
      children: [
        Expanded(
          child: WizardProgressIndicator(
            currentStep: state.currentQuestionIndex,
            totalSteps: state.totalSteps,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        if (state.isEditMode) ...[
          AppButton.text(
            text: 'Save',
            onPressed: () {
              context.read<GuidedJournalEntryBloc>().add(
                const GuidedJournalEntryBlocEvent.saveEntry(),
              );
            },
            textColor: AppColorType.primary,
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
        IconButton(
          icon: const Icon(Icons.close, size: 22),
          onPressed: () async {
            if (!state.hasUnsavedChanges) {
              context.pop();
              return;
            }
            final shouldLeave = await _showExitConfirmation(
              context,
              isEditMode: state.isEditMode,
            );
            if (shouldLeave && context.mounted) {
              context.pop();
            }
          },
          constraints: const BoxConstraints(),
          padding: const EdgeInsets.all(AppSpacing.xs),
        ),
      ],
    );
  }
}
