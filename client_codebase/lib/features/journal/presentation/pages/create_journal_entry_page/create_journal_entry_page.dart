import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/journal/domain/services/retrospection_availability_service.dart';
import 'package:scope/features/journal/presentation/pages/create_journal_entry_page/bloc/create_journal_entry_bloc.dart';
import 'package:scope/features/journal/presentation/widgets/habit_statistics_section.dart';
import 'package:scope/features/journal/presentation/widgets/journal_time_period_badge.dart';
import 'package:scope/features/journal/presentation/widgets/task_suggestions_section.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class CreateJournalEntryPage extends StatefulWidget {
  const CreateJournalEntryPage({
    required this.timePeriod,
    this.purpose,
    this.goalId,
    super.key,
  });

  final TimePeriod timePeriod;
  final JournalEntryPurpose? purpose;
  final String? goalId;

  @override
  State<CreateJournalEntryPage> createState() => _CreateJournalEntryPageState();
}

class _CreateJournalEntryPageState extends State<CreateJournalEntryPage> {
  late final FormGroup _form;
  static const String _headlineFieldKey = 'headline_field';
  static const String _contentFieldKey = 'content_field';

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _headlineFieldKey: FormControl<String>(
        validators: [Validators.required, Validators.maxLength(100)],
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
      create: (_) => getIt<CreateJournalEntryBloc>()
        ..add(
          CreateJournalEntryBlocEvent.watchTaskSuggestions(
            timePeriod: widget.timePeriod,
          ),
        )
        ..add(
          CreateJournalEntryBlocEvent.watchHabitStatistics(
            timePeriod: widget.timePeriod,
          ),
        ),
      child: BlocListener<CreateJournalEntryBloc, CreateJournalEntryBlocState>(
        listenWhen: (prev, curr) => prev.status != curr.status,
        listener: (context, state) {
          if (state.status == CreateJournalEntryStatus.success &&
              state.createdEntryId != null &&
              context.mounted) {
            JournalEntryDetailRoute(
              entryId: state.createdEntryId!,
            ).pushReplacement(context);
          }
        },
        child: BlocBuilder<CreateJournalEntryBloc, CreateJournalEntryBlocState>(
          builder: _buildPage,
        ),
      ),
    );
  }

  Widget _buildPage(BuildContext context, CreateJournalEntryBlocState state) {
    final isSaving = state.status == CreateJournalEntryStatus.saving;

    return PageRoot(
      title: _getPageTitle(),
      smallAppBar: true,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            JournalTimePeriodBadge(
              timePeriod: widget.timePeriod,
              showIcon: true,
            ),
            const SizedBox(height: AppSpacing.md),
            const TaskSuggestionsSection(),
            const SizedBox(height: AppSpacing.md),
            const HabitStatisticsSection(),
            const SizedBox(height: AppSpacing.md),
            AppContainer(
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
                        ValidationMessage.required: (_) =>
                            'Headline is required',
                        ValidationMessage.maxLength: (_) =>
                            'Headline cannot be longer than 100 characters',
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
                        ValidationMessage.required: (_) =>
                            'Content is required',
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton.largePrimary(
              fullWidth: true,
              tallButton: true,
              text: 'Create Journal Entry',
              icon: Icons.add_rounded,
              isLoading: isSaving,
              disabled: isSaving,
              onPressed: () => _onSavePressed(context),
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }

  void _onSavePressed(BuildContext context) {
    _form.markAllAsTouched();
    if (!_form.valid) return;

    final headline = _form.control(_headlineFieldKey).value as String? ?? '';
    final content = _form.control(_contentFieldKey).value as String? ?? '';

    context.read<CreateJournalEntryBloc>().add(
      CreateJournalEntryBlocEvent.createEntry(
        headline: headline,
        content: content,
        timePeriod: widget.timePeriod,
        purpose: widget.purpose ?? JournalEntryPurpose.normalWrite,
        goalId: widget.goalId,
      ),
    );
  }

  String _getPageTitle() {
    final purpose = widget.purpose;
    if (purpose == null || purpose == JournalEntryPurpose.normalWrite) {
      return 'New Journal Entry';
    }
    if (purpose == JournalEntryPurpose.plan) {
      return 'New Plan';
    }
    return 'New ${RetrospectionAvailabilityService.getRetrospectionDisplayName(widget.timePeriod.timePeriodType)}';
  }
}
