import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/journal/domain/models/guided_content_segment.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/presentation/modals/external_ai_warning_modal.dart';
import 'package:scope/features/journal/presentation/pages/journal_entry_detail_page/bloc/journal_entry_detail_bloc.dart';
import 'package:scope/features/journal/presentation/utils/guided_content_parser.dart';
import 'package:scope/features/journal/presentation/utils/journal_ai_eligibility.dart';
import 'package:scope/features/journal/presentation/widgets/journal_time_period_badge.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/context_menu/app_context_menu_button.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class JournalEntryDetailPage extends StatefulWidget {
  const JournalEntryDetailPage({required this.entryId, super.key});

  final String entryId;

  @override
  State<JournalEntryDetailPage> createState() => _JournalEntryDetailPageState();
}

class _JournalEntryDetailPageState extends State<JournalEntryDetailPage> {
  late final FormGroup _form;

  static const String _headlineFieldKey = 'headline_field';
  static const String _contentFieldKey = 'content_field';

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _headlineFieldKey: FormControl<String>(
        validators: [Validators.required],
      ),
      _contentFieldKey: FormControl<String>(
        validators: [Validators.required],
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
    return BlocProvider(
      create: (_) => getIt<JournalEntryDetailBloc>(param1: widget.entryId),
      child: BlocConsumer<JournalEntryDetailBloc, JournalEntryDetailBlocState>(
        listenWhen: (prev, curr) =>
            prev.isEditing != curr.isEditing ||
            prev.entry != curr.entry ||
            prev.status != curr.status,
        listener: (context, state) {
          if (state.isEditing && state.entry != null) {
            _form.control(_headlineFieldKey).value = state.entry!.headline;
            _form.control(_contentFieldKey).value = state.entry!.content;
          }
          if (state.status == JournalEntryDetailStatus.deleted &&
              context.mounted) {
            Navigator.of(context).pop();
          }
        },
        builder: _buildPage,
      ),
    );
  }

  Widget _buildPage(BuildContext context, JournalEntryDetailBlocState state) {
    switch (state.status) {
      case JournalEntryDetailStatus.loading:
        return const PageRoot(
          smallAppBar: true,
          body: Center(
            child: AppLoader(loadingMessage: 'Loading journal entry...'),
          ),
        );
      case JournalEntryDetailStatus.error:
        return PageRoot(
          smallAppBar: true,
          body: Center(
            child: TryAgainPlaceholder(
              message: 'Failed to load journal entry',
              onTryAgain: () {
                context.read<JournalEntryDetailBloc>().add(
                  JournalEntryDetailBlocEvent.loadEntry(widget.entryId),
                );
              },
            ),
          ),
        );
      case JournalEntryDetailStatus.deleted:
        // listener auto-pops, render nothing meanwhile
        return const SizedBox.shrink();
      case JournalEntryDetailStatus.loaded:
      case JournalEntryDetailStatus.saving:
        if (state.entry == null) {
          return PageRoot(
            smallAppBar: true,
            body: Center(child: AppText.body('Entry not found.')),
          );
        }
        if (state.isEditing) {
          return _buildEditMode(context, state);
        }
        return _buildReadMode(context, state);
    }
  }

  Widget _buildReadMode(
    BuildContext context,
    JournalEntryDetailBlocState state,
  ) {
    final entry = state.entry!;
    final isGuided = entry.guidedJournalQuestionSetId != null;

    return PageRoot(
      title: 'Journal Entry',
      actions: [
        AppContextMenuButton(
          items: [
            AppContextMenuItem(
              value: 'edit',
              label: 'Edit',
              icon: Icons.edit_outlined,
            ),
            AppContextMenuItem(
              value: 'delete',
              label: 'Delete',
              icon: Icons.delete_outline,
              labelColor: AppColorType.errorLight,
            ),
          ],
          onItemSelected: (value) {
            if (value == 'edit') {
              _onEditPressed(context, state);
            } else if (value == 'delete') {
              _showDeleteConfirmation(context);
            }
          },
        ),
      ],

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMetadataSection(entry, state),
            const SizedBox(height: AppSpacing.md),
            const Divider(height: 0),
            const SizedBox(height: AppSpacing.smx),
            if (isGuided)
              _buildGuidedContent(entry)
            else
              _buildFreeWriteContent(entry),
            if (!isGuided) ...[
              const SizedBox(height: AppSpacing.lg),
              _buildAiSection(context, state),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEditMode(
    BuildContext context,
    JournalEntryDetailBlocState state,
  ) {
    final isSaving = state.status == JournalEntryDetailStatus.saving;

    return PageRoot(
      title: 'Edit Entry',
      smallAppBar: true,
      actions: [
        AppIconButton(
          icon: Icons.close,
          onPressed: isSaving
              ? null
              : () {
                  context.read<JournalEntryDetailBloc>().add(
                    const JournalEntryDetailBlocEvent.toggleEditMode(),
                  );
                },
        ),
        AppIconButton(
          icon: Icons.check_rounded,
          iconColor: AppColorType.primary,
          onPressed: isSaving ? null : () => _onSavePressed(context),
        ),
      ],
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: AppContainer(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: ReactiveForm(
            formGroup: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: AppSpacing.xs),
                  child: AppText.medium(
                    'Headline',
                    boldText: true,
                    colorType: AppColorType.textLight,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                ReactiveAppTextField(
                  formControlName: _headlineFieldKey,
                  labelText: 'Headline',
                  validationMessages: {
                    ValidationMessage.required: (_) => 'Headline is required',
                  },
                ),

                const SizedBox(height: AppSpacing.smx),

                Padding(
                  padding: const EdgeInsets.only(left: AppSpacing.xs),
                  child: AppText.medium(
                    'Journal Entry Content',
                    boldText: true,
                    colorType: AppColorType.textLight,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                ReactiveAppTextField(
                  formControlName: _contentFieldKey,
                  labelText: 'Content',
                  maxLines: 9999,
                  minLines: 10,
                  validationMessages: {
                    ValidationMessage.required: (_) => 'Content is required',
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showDeleteConfirmation(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => BaseModal(
        title: 'Delete journal entry?',
        content: AppText.body(
          'Are you sure you want to delete this journal entry? This action cannot be undone.',
        ),
        showCloseButton: false,
        actions: [
          AppButton.text(
            text: 'Cancel',
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton.text(
            text: 'Delete',
            onPressed: () => Navigator.of(dialogContext).pop(true),
            textColor: AppColorType.error,
          ),
        ],
      ),
    );

    if ((result ?? false) && context.mounted) {
      context.read<JournalEntryDetailBloc>().add(
        const JournalEntryDetailBlocEvent.deleteEntry(),
      );
    }
  }

  void _onEditPressed(
    BuildContext context,
    JournalEntryDetailBlocState state,
  ) {
    final entry = state.entry!;
    if (entry.guidedJournalQuestionSetId != null) {
      // guided entries edit through the wizard, free write edits inline
      GuidedJournalEntryRoute.fromTimePeriod(
        questionSetId: entry.guidedJournalQuestionSetId!,
        timePeriod: entry.timePeriod,
        entryId: entry.id,
      ).push<void>(context);
    } else {
      context.read<JournalEntryDetailBloc>().add(
        const JournalEntryDetailBlocEvent.toggleEditMode(),
      );
    }
  }

  void _onSavePressed(BuildContext context) {
    _form.markAllAsTouched();
    if (!_form.valid) return;

    final headline = _form.control(_headlineFieldKey).value as String? ?? '';
    final content = _form.control(_contentFieldKey).value as String? ?? '';

    context.read<JournalEntryDetailBloc>().add(
      JournalEntryDetailBlocEvent.saveEdit(
        headline: headline,
        content: content,
      ),
    );
  }

  Widget _buildMetadataSection(
    JournalEntry entry,
    JournalEntryDetailBlocState state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          entry.headline,
          colorType: AppColorType.textPrimary,
          boldText: true,
          bigBody: true,
        ),

        const SizedBox(height: AppSpacing.sm),

        JournalTimePeriodBadge(
          timePeriod: entry.timePeriod,
          showIcon: true,
        ),

        if (state.linkedGoal != null) ...[
          const SizedBox(height: AppSpacing.sm),
          GestureDetector(
            onTap: () {
              GoalDetailRoute(goalId: state.linkedGoal!.id).push<void>(context);
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppIcon(
                  icon: Icons.flag_rounded,
                  size: 16,
                  color: AppColorType.primary,
                ),
                const SizedBox(width: AppSpacing.xs),
                AppText.medium(
                  state.linkedGoal!.name,
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
        ],
        if (entry.guidedJournalQuestionSetId != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppIcon(
                icon: Icons.format_list_bulleted,
                size: 16,
                color: AppColorType.primary,
              ),
              const SizedBox(width: AppSpacing.xs),
              AppText.medium(
                'Guided journal',
                colorType: AppColorType.textLight,
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildGuidedContent(JournalEntry entry) {
    final segments = GuidedContentParser.parse(entry.content);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < segments.length; i++) ...[
          _buildGuidedSegment(segments[i]),
          if (i < segments.length - 1) ...[
            const SizedBox(height: AppSpacing.lg),
          ],
        ],
      ],
    );
  }

  Widget _buildGuidedSegment(GuidedContentSegment segment) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.medium(
          segment.question,
          boldText: true,
          colorType: AppColorType.textPrimary,
        ),
        const SizedBox(height: AppSpacing.xs),
        AppText.body(
          segment.answer.isEmpty ? '(No answer)' : segment.answer,
          colorType: AppColorType.textLight,
        ),
      ],
    );
  }

  Widget _buildFreeWriteContent(JournalEntry entry) {
    return AppText.body(entry.content, colorType: AppColorType.textLight);
  }

  Widget _buildAiSection(
    BuildContext context,
    JournalEntryDetailBlocState state,
  ) {
    final entry = state.entry!;
    final canAnalyze = JournalAiEligibility.canAnalyzeEntry(
      entry,
      state.siblingEntries,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (canAnalyze) ...[
          AppButton.smallPrimary(
            text: 'Analyze with AI',
            icon: Icons.auto_awesome_rounded,
            isLoading: state.isAnalyzing,
            onPressed: () async {
              final confirmed = await ExternalAiWarningModal.show(context);
              if (!confirmed || !context.mounted) return;
              context.read<JournalEntryDetailBloc>().add(
                const JournalEntryDetailBlocEvent.analyzeWithAi(),
              );
            },
            showBorder: true,
            borderColor: AppColorType.primaryTransparent,
            smallText: true,
          ),
        ],
        if (entry.aiAnalyzedAtUtc != null) ...[
          _buildAiStatsSummary(entry),
        ],
      ],
    );
  }

  Widget _buildAiStatsSummary(JournalEntry entry) {
    if (!entry.hasAiStatChanges) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppIcon(
            icon: Icons.auto_awesome_rounded,
            color: AppColorType.primary,
            size: AppSpacing.mdx,
          ),
          const SizedBox(width: AppSpacing.smx),
          Flexible(
            child: AppText.body(
              'No real-life stat granted by AI',
              colorType: AppColorType.textLight,
            ),
          ),
        ],
      );
    }

    final stats = <StatEntry>[
      if (entry.gainedStrength != null && entry.gainedStrength != 0)
        StatEntry(
          icon: Icons.fitness_center,
          label: 'Strength',
          value: entry.gainedStrength!,
        ),
      if (entry.gainedIntelligence != null && entry.gainedIntelligence != 0)
        StatEntry(
          icon: Icons.school,
          label: 'Intelligence',
          value: entry.gainedIntelligence!,
        ),
      if (entry.gainedSocial != null && entry.gainedSocial != 0)
        StatEntry(
          icon: Icons.people,
          label: 'Social',
          value: entry.gainedSocial!,
        ),
      if (entry.gainedVitality != null && entry.gainedVitality != 0)
        StatEntry(
          icon: Icons.health_and_safety,
          label: 'Vitality',
          value: entry.gainedVitality!,
        ),
      if (entry.gainedClarity != null && entry.gainedClarity != 0)
        StatEntry(
          icon: Icons.self_improvement,
          label: 'Clarity',
          value: entry.gainedClarity!,
        ),
      if (entry.gainedCharisma != null && entry.gainedCharisma != 0)
        StatEntry(
          icon: Icons.record_voice_over,
          label: 'Charisma',
          value: entry.gainedCharisma!,
        ),
      if (entry.gainedWillpower != null && entry.gainedWillpower != 0)
        StatEntry(
          icon: Icons.psychology,
          label: 'Willpower',
          value: entry.gainedWillpower!,
        ),
    ];

    return StatsSummarySection(
      title: 'AI granted real-life stats:',
      stats: stats,
    );
  }
}
