import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/crop_config.dart';
import 'package:scope/app/services/image_picker_service.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/app/ui/pages/loading_page.dart';
import 'package:scope/app/ui/pages/not_found_page.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_bloc.dart';
import 'package:scope/features/habits/presentation/pages/habit_publish_page/bloc/habit_publish_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/banner_image_selector.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class HabitPublishPage extends StatelessWidget {
  const HabitPublishPage({required this.habitId, super.key});

  final String habitId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HabitPublishBloc>(),
      child: BlocBuilder<HabitBloc, HabitBlocState>(
        builder: (context, habitState) {
          if (habitState.status == GlobalHabitBlocStatus.loading) {
            return const LoadingPage();
          }
          final habit = habitState.habits.firstWhereOrNull(
            (item) => item.id == habitId,
          );
          if (habit == null) {
            return const NotFoundPage(message: 'Habit not found');
          }
          return BlocConsumer<HabitPublishBloc, HabitPublishBlocState>(
            listener: (context, state) {
              if (state.blocStatus == HabitPublishBlocStatus.success) {
                getIt<SnackBarService>().showSnackBar(
                  message: 'Habit published successfully!',
                  type: SnackBarType.success,
                );
                if (context.canPop()) {
                  context.pop();
                }
              } else if (state.blocStatus == HabitPublishBlocStatus.error) {
                getIt<SnackBarService>().showSnackBar(
                  message: state.errorMessage ?? 'Failed to publish habit',
                  type: SnackBarType.error,
                );
              }
            },
            builder: (context, state) {
              return PageRoot(
                title: 'Publish Habit',
                trailingTitleIcon: Icons.public_rounded,
                body: _buildBody(context, state, habit),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    HabitPublishBlocState state,
    Habit habit,
  ) {
    final isLoading = state.blocStatus == HabitPublishBlocStatus.loading;
    final hasSelectedImage = state.selectedImageData != null;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppIcon(
                icon: Icons.verified_rounded,
                color: AppColorType.primary,
                size: AppSpacing.md,
              ),
              const SizedBox(width: AppSpacing.xs),
              AppText.medium(
                'Become a creator:',
                colorType: AppColorType.textLight,
                boldText: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.medium(
            'Publishing habit will create an independent copy of this habit that will be visible to other users. This public copy will then be shown in the premade habits library for other users to browse and add to their own habits.',
            colorType: AppColorType.textDark,
          ),

          const SizedBox(height: AppSpacing.md),

          Row(
            children: [
              const AppIcon(
                icon: Icons.published_with_changes,
                color: AppColorType.primary,
                size: AppSpacing.md,
              ),
              const SizedBox(width: AppSpacing.xs),
              AppText.medium(
                'Published and local version:',
                colorType: AppColorType.textLight,
                boldText: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.medium(
            'Your will still be able to edit your local original habit independently from the published version. To update the published version, you have to explicitly enter the edit mode from the published habits page.',
            colorType: AppColorType.textDark,
          ),

          const SizedBox(height: AppSpacing.lg),
          const Divider(
            height: 0,
            thickness: 0,
          ),
          const SizedBox(height: AppSpacing.lg),

          // Banner image section
          AppText.medium(
            'Select a banner image for your habit:',
            boldText: true,
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.sm),
          _buildBannerImageSelector(context, state),
          const SizedBox(height: AppSpacing.xl),

          AppButton.largePrimary(
            text: isLoading ? 'Publishing...' : 'Publish Habit',
            onPressed: isLoading || !hasSelectedImage
                ? () {}
                : () {
                    context.read<HabitPublishBloc>().add(
                      HabitPublishBlocEvent.publishHabit(habit: habit),
                    );
                  },
            icon: isLoading ? null : Icons.public_rounded,
            isLoading: isLoading,
            loadingText: 'Publishing...',
            disabled: isLoading || !hasSelectedImage,
          ),
        ],
      ),
    );
  }

  Widget _buildBannerImageSelector(
    BuildContext context,
    HabitPublishBlocState state,
  ) {
    return BannerImageSelector(
      selectedImageData: state.selectedImageData,
      onTap: () => _onSelectImage(context),
    );
  }

  Future<void> _onSelectImage(BuildContext context) async {
    final imagePickerService = getIt<ImagePickerService>();

    final result = await imagePickerService.pickAndProcessImage(
      context,
      cropConfig: CropConfig.habitBanner,
    );

    switch (result) {
      case Failure(:final message):
        if (message != ImagePickerService.canceledErrorCode &&
            context.mounted) {
          getIt<SnackBarService>().showSnackBar(
            message: message,
            type: SnackBarType.error,
          );
        }
      case Success(:final value):
        if (context.mounted) {
          context.read<HabitPublishBloc>().add(
            HabitPublishBlocEvent.selectImage(
              imageData: value.imageData,
              contentType: value.contentType,
            ),
          );
        }
    }
  }
}
