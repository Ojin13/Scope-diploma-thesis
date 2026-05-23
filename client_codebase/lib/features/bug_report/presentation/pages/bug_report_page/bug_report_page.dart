import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/image_picker_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/bug_report/presentation/pages/bug_report_page/bloc/bug_report_bloc.dart';
import 'package:scope/features/bug_report/presentation/pages/bug_report_page/dto/bug_report_submit_dto.dart';
import 'package:scope/features/settings/presentation/global_bloc/settings_bloc.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';
import 'package:url_launcher/url_launcher.dart';

class BugReportPage extends StatefulWidget {
  const BugReportPage({super.key});

  @override
  State<BugReportPage> createState() => _BugReportPageState();
}

class _BugReportPageState extends State<BugReportPage> {
  static const _emailControl = 'email';
  static const _descriptionControl = 'description';

  late final FormGroup _form;

  @override
  void initState() {
    super.initState();

    final userEmail = context.read<AuthBloc>().state.currentUser?.email ?? '';

    _form = FormGroup({
      _emailControl: FormControl<String>(
        value: userEmail,
        validators: [Validators.required, Validators.email],
      ),
      _descriptionControl: FormControl<String>(
        validators: [Validators.required, Validators.minLength(10)],
      ),
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<BugReportBloc>(),
      child: BlocBuilder<BugReportBloc, BugReportBlocState>(
        builder: (context, state) {
          return PageRoot(
            title: 'Report a Bug',
            body: state.status == BugReportStatus.success
                ? _buildSuccessView(state)
                : _buildFormView(context, state),
          );
        },
      ),
    );
  }

  Widget _buildSuccessView(BugReportBlocState state) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AppIcon(
              icon: Icons.emoji_events,
              color: AppColorType.ternary,
              size: 100,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppText.title(
              'Report Submitted\nThank you!',
              boldText: true,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: AppSpacing.md),

            AppText.body(
              'Report ID:',
              colorType: AppColorType.textDark,
              boldText: true,
            ),
            const SizedBox(height: AppSpacing.sm),
            AppContainer(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: SelectableText(
                state.reportId ?? '',
                style: AppTextStyles.body.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            AppText.body(
              'To get updates on this issue, join our Discord server and create a new thread in the #bug-reports channel. Then attach the report ID to that thread and we will post updates on the issue there.',
              colorType: AppColorType.textLight,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),

            AppButton.largePrimary(
              text: 'Done',
              fullWidth: true,
              onPressed: () => context.pop(),
            ),

            const SizedBox(height: AppSpacing.sm),

            _buildDiscordCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscordCard() {
    return BlocBuilder<SettingsBloc, SettingsBlocState>(
      buildWhen: (prev, curr) => prev.appConfig != curr.appConfig,
      builder: (context, settingsState) {
        final discordUrl = settingsState.appConfig?.discordUrl;
        if (discordUrl == null) {
          return const SizedBox.shrink();
        }

        return MenuItemCard(
          icon: Icons.discord,
          title: 'Open Discord Server',
          showChevron: false,
          centerContent: true,
          onTap: () => launchUrl(Uri.parse(discordUrl)),
        );
      },
    );
  }

  Widget _buildFormView(BuildContext context, BugReportBlocState state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.body(
            'Something is not working as expected? Let us know by filling out the form below and we will look into it as soon as possible! Thank you.',
          ),
          const SizedBox(height: AppSpacing.sm),
          AppText.medium(
            'Please submit the bug report as soon as possible after encountering the issue. It helps us to analyze the logs more effectively and understand what went wrong.',
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.md),
          AppContainer(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: ReactiveForm(
              formGroup: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.sm),
                  _buildEmailField(),
                  const SizedBox(height: AppSpacing.lg),
                  _buildDescriptionField(),
                  const SizedBox(height: AppSpacing.lg),
                  _buildScreenshotsSection(context, state),
                  const SizedBox(height: AppSpacing.xl),
                  _buildSubmitButton(context, state),
                  const SizedBox(height: AppSpacing.sm),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }

  Widget _buildEmailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AppIcon(
              icon: Icons.email_outlined,
              color: AppColorType.primary,
              size: AppSpacing.md,
            ),
            const SizedBox(width: AppSpacing.sm),
            AppText.body(
              'Contact email',
              colorType: AppColorType.textLight,
              boldText: true,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        ReactiveAppTextField(
          formControlName: _emailControl,
          labelText: 'Email address',
          validationMessages: {
            ValidationMessage.required: (_) => 'Email is required',
            ValidationMessage.email: (_) => 'Enter a valid email address',
          },
        ),
      ],
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AppIcon(
              icon: Icons.format_list_bulleted,
              color: AppColorType.primary,
              size: AppSpacing.md,
            ),
            const SizedBox(width: AppSpacing.sm),
            AppText.body(
              'Description of the issue',
              colorType: AppColorType.textLight,
              boldText: true,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        ReactiveAppTextField(
          formControlName: _descriptionControl,
          labelText: 'Describe the issue...',
          minLines: 5,
          maxLines: 10,
          validationMessages: {
            ValidationMessage.required: (_) => 'Description is required',
            ValidationMessage.minLength: (_) =>
                'Please provide at least 10 characters',
          },
        ),
      ],
    );
  }

  Widget _buildScreenshotsSection(
    BuildContext context,
    BugReportBlocState state,
  ) {
    const maxScreenshots = 3;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AppIcon(
              icon: Icons.image_outlined,
              color: AppColorType.primary,
              size: AppSpacing.md,
            ),
            const SizedBox(width: AppSpacing.sm),
            AppText.medium(
              'Screenshots of the issue (optional)',
              colorType: AppColorType.textLight,
              boldText: true,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        AppText.medium(
          'Up to $maxScreenshots screenshots to help us understand the issue',
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          height: 100,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: state.screenshots.length < maxScreenshots
                ? state.screenshots.length + 1
                : state.screenshots.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
            itemBuilder: (context, index) {
              if (index == state.screenshots.length) {
                return _buildAddScreenshotButton(context);
              }
              return _buildScreenshotThumbnail(context, index, state);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAddScreenshotButton(BuildContext context) {
    return GestureDetector(
      onTap: () => _pickScreenshot(context),
      child: AppContainer(
        backgroundColor: AppColorType.inputColor,
        useDashedBorder: true,
        showBorder: true,
        borderColor: AppColorType.textDark,
        width: 100,
        height: 100,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AppIcon(
              icon: Icons.add_photo_alternate,
              color: AppColorType.textLight,
            ),
            const SizedBox(height: AppSpacing.xs),
            AppText.small('Add', colorType: AppColorType.textLight),
          ],
        ),
      ),
    );
  }

  Widget _buildScreenshotThumbnail(
    BuildContext context,
    int index,
    BugReportBlocState state,
  ) {
    final screenshot = state.screenshots[index];

    return Stack(
      children: [
        AppImage.memory(
          imageData: screenshot.imageData,
          width: 100,
          height: 100,
          fit: BoxFit.cover,
          roundTL: true,
          roundTR: true,
          roundBL: true,
          roundBR: true,
        ),
        Positioned(
          top: 2,
          right: 2,
          child: GestureDetector(
            onTap: () => context.read<BugReportBloc>().add(
              BugReportBlocEvent.removeScreenshot(index: index),
            ),
            child: const AppContainer(
              backgroundColor: AppColorType.containerDark,
              padding: EdgeInsets.all(AppSpacing.xxs),
              child: AppIcon(
                icon: Icons.close,
                color: AppColorType.white,
                size: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _pickScreenshot(BuildContext context) async {
    final imagePickerService = getIt<ImagePickerService>();
    final result = await imagePickerService.pickAndProcessImage(context);

    if (!context.mounted) {
      return;
    }

    switch (result) {
      case Success(:final value):
        context.read<BugReportBloc>().add(
          BugReportBlocEvent.addScreenshot(
            imageData: value.imageData,
            contentType: value.contentType,
          ),
        );
      case Failure():
        break;
    }
  }

  Widget _buildSubmitButton(
    BuildContext context,
    BugReportBlocState state,
  ) {
    final isSubmitting = state.status == BugReportStatus.submitting;

    return ReactiveFormConsumer(
      builder: (context, form, child) {
        return AppButton.largePrimary(
          text: 'Submit Bug Report',
          fullWidth: true,
          isLoading: isSubmitting,
          loadingText: 'Submitting...',
          disabled: form.invalid || isSubmitting,
          onPressed: () {
            _form.markAllAsTouched();
            if (!_form.valid) return;

            final dto = BugReportSubmitDto(
              contactEmail: _form.control(_emailControl).value as String,
              description: _form.control(_descriptionControl).value as String,
            );

            context.read<BugReportBloc>().add(
              BugReportBlocEvent.submitBugReport(dto: dto),
            );
          },
        );
      },
    );
  }
}
