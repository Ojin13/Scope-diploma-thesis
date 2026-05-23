import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/onboarding/presentation/pages/notification_permission_page/notification_permission_cubit.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class NotificationPermissionPage extends StatefulWidget {
  const NotificationPermissionPage({super.key});

  @override
  State<NotificationPermissionPage> createState() =>
      _NotificationPermissionPageState();
}

class _NotificationPermissionPageState extends State<NotificationPermissionPage>
    with WidgetsBindingObserver {
  static const _notificationTypes = [
    _NotificationType(
      icon: Icons.favorite_rounded,
      title: 'Habit Reminders',
      description: 'Daily nudges so you never miss your routine.',
    ),
    _NotificationType(
      icon: Icons.check_circle_outline_rounded,
      title: 'Per-Habit Alerts',
      description: 'Custom reminders at the perfect moment for each habit.',
    ),
    _NotificationType(
      icon: Icons.flag_rounded,
      title: 'Quest Ready',
      description: 'Get notified when an adventure quest is ready to battle.',
    ),
    _NotificationType(
      icon: Icons.edit_note_rounded,
      title: 'Reflection Time',
      description:
          'A gentle reminder when it is time to write your goal retrospection.',
    ),
  ];

  late final NotificationPermissionCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = getIt<NotificationPermissionCubit>()..checkPermissionStatus();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _cubit.close();
    super.dispose();
  }

  // re-check on resume because Android exact-alarm grants happen in system
  // Settings and we need to catch that without the user tapping anything
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _cubit.checkPermissionStatus();
    }
  }

  void _navigateForward() {
    const HabitListRoute().go(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child:
          BlocListener<
            NotificationPermissionCubit,
            NotificationPermissionState
          >(
            // iOS: canScheduleExactAlarms is always true so this fires
            // once notifications are granted. Android: fires once exact
            // alarms are granted too.
            listenWhen: (prev, curr) =>
                (!prev.isGranted || !prev.canScheduleExactAlarms) &&
                curr.isGranted &&
                curr.canScheduleExactAlarms,
            listener: (context, state) => _navigateForward(),
            child: PopScope(
              canPop: false,
              child: Scaffold(
                backgroundColor:
                    Theme.of(
                      context,
                    ).extension<AppColors>()!.getColor(
                      AppColorType.backgroundColor,
                    ),
                body: SafeArea(
                  child:
                      BlocBuilder<
                        NotificationPermissionCubit,
                        NotificationPermissionState
                      >(
                        builder: (context, state) {
                          if (state.isLoading) {
                            return const SizedBox.shrink();
                          }
                          if (state.isGranted &&
                              !state.canScheduleExactAlarms) {
                            return _ExactAlarmsContent(
                              onPrimary: () {
                                context
                                    .read<NotificationPermissionCubit>()
                                    .requestExactAlarmsPermission();
                              },
                              onSkip: _navigateForward,
                            );
                          }
                          return _NotificationsContent(
                            isPermanentlyDenied: state.isPermanentlyDenied,
                            notificationTypes: _notificationTypes,
                            onPrimary: () {
                              final cubit = context
                                  .read<NotificationPermissionCubit>();
                              if (state.isPermanentlyDenied) {
                                cubit.openSettings();
                              } else {
                                cubit.requestPermission();
                              }
                            },
                            onSkip: _navigateForward,
                          );
                        },
                      ),
                ),
              ),
            ),
          ),
    );
  }
}

class _NotificationsContent extends StatelessWidget {
  const _NotificationsContent({
    required this.isPermanentlyDenied,
    required this.notificationTypes,
    required this.onPrimary,
    required this.onSkip,
  });

  final bool isPermanentlyDenied;
  final List<_NotificationType> notificationTypes;
  final VoidCallback onPrimary;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final title = isPermanentlyDenied
        ? 'Notifications Blocked'
        : 'Stay on Track';
    final description = isPermanentlyDenied
        ? 'Notification permission was denied. To receive habit reminders '
              'and quest alerts, you can enable notifications in your '
              'device settings.'
        : 'Enable notifications and we will keep you on top of '
              'your habits, quests and reflections.';
    final primaryText = isPermanentlyDenied
        ? 'Open Settings'
        : 'Enable Notifications';
    final skipText = isPermanentlyDenied ? 'Skip' : 'Not Now';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: AppSpacing.lg),
                      AppIcon(
                            icon: isPermanentlyDenied
                                ? Icons.notifications_off_rounded
                                : Icons.notifications_active_rounded,
                            size: 80,
                            color: isPermanentlyDenied
                                ? AppColorType.textLight
                                : AppColorType.primary,
                          )
                          .animate()
                          .fade(duration: 500.ms)
                          .scale(
                            begin: const Offset(0.8, 0.8),
                            duration: 500.ms,
                          ),
                      const SizedBox(height: AppSpacing.lg),
                      AppText.title(
                            title,
                            textAlign: TextAlign.center,
                            noPadding: true,
                          )
                          .animate()
                          .fade(delay: 100.ms, duration: 500.ms)
                          .slideY(begin: 0.3, delay: 100.ms, duration: 500.ms),
                      const SizedBox(height: AppSpacing.md),
                      AppText.medium(
                            description,
                            textAlign: TextAlign.center,
                            colorType: AppColorType.textLight,
                          )
                          .animate()
                          .fade(delay: 250.ms, duration: 500.ms)
                          .slideY(begin: 0.2, delay: 250.ms, duration: 500.ms),
                      if (!isPermanentlyDenied) ...[
                        const SizedBox(height: AppSpacing.md),
                        _NotificationTypeList(types: notificationTypes),
                      ],
                      const SizedBox(height: AppSpacing.lg),
                    ],
                  ),
                ),
              ),
            ),
          ),
          AppButton.largePrimary(
                text: primaryText,
                onPressed: onPrimary,
              )
              .animate()
              .fade(delay: 400.ms, duration: 500.ms)
              .slideY(begin: 0.3, delay: 400.ms, duration: 500.ms),
          const SizedBox(height: AppSpacing.md),
          AppButton.text(
            text: skipText,
            onPressed: onSkip,
          ).animate().fade(delay: 500.ms, duration: 500.ms),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}

// Android-only follow-up after notifications were granted but exact alarms
// still aren't. Opens system Settings and re-checks on resume.
class _ExactAlarmsContent extends StatelessWidget {
  const _ExactAlarmsContent({required this.onPrimary, required this.onSkip});

  final VoidCallback onPrimary;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: AppSpacing.lg),
                      const AppIcon(
                            icon: Icons.alarm_rounded,
                            size: 80,
                            color: AppColorType.primary,
                          )
                          .animate()
                          .fade(duration: 500.ms)
                          .scale(
                            begin: const Offset(0.8, 0.8),
                            duration: 500.ms,
                          ),
                      const SizedBox(height: AppSpacing.lg),
                      AppText.title(
                            'Precise timing',
                            textAlign: TextAlign.center,
                            noPadding: true,
                          )
                          .animate()
                          .fade(delay: 100.ms, duration: 500.ms)
                          .slideY(begin: 0.3, delay: 100.ms, duration: 500.ms),
                      const SizedBox(height: AppSpacing.md),
                      AppText.medium(
                            'Android needs extra permission to deliver quest '
                            'completion notifications at the exact second '
                            'your timer runs out. Without it, notifications '
                            'may arrive several minutes late.',
                            textAlign: TextAlign.center,
                            colorType: AppColorType.textLight,
                          )
                          .animate()
                          .fade(delay: 250.ms, duration: 500.ms)
                          .slideY(begin: 0.2, delay: 250.ms, duration: 500.ms),
                      const SizedBox(height: AppSpacing.lg),
                    ],
                  ),
                ),
              ),
            ),
          ),
          AppButton.largePrimary(
                text: 'Allow exact alarms',
                onPressed: onPrimary,
              )
              .animate()
              .fade(delay: 400.ms, duration: 500.ms)
              .slideY(begin: 0.3, delay: 400.ms, duration: 500.ms),
          const SizedBox(height: AppSpacing.md),
          AppButton.text(
            text: 'Skip',
            onPressed: onSkip,
          ).animate().fade(delay: 500.ms, duration: 500.ms),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}

class _NotificationTypeList extends StatelessWidget {
  const _NotificationTypeList({required this.types});

  final List<_NotificationType> types;

  static const _baseDelayMs = 500;
  static const _staggerMs = 150;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < types.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSpacing.sm),
          _NotificationTypeRow(type: types[i])
              .animate()
              .fade(
                delay: (_baseDelayMs + i * _staggerMs).ms,
                duration: 400.ms,
              )
              .slideX(
                begin: 0.2,
                delay: (_baseDelayMs + i * _staggerMs).ms,
                duration: 400.ms,
                curve: Curves.easeOutCubic,
              ),
        ],
      ],
    );
  }
}

class _NotificationTypeRow extends StatelessWidget {
  const _NotificationTypeRow({required this.type});

  final _NotificationType type;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      showBorder: true,
      borderColor: AppColorType.containerDark,
      padding: const EdgeInsets.all(AppSpacing.smx),
      child: Row(
        children: [
          AppContainer(
            width: 44,
            height: 44,
            customRadius: 22,
            backgroundColor: AppColorType.primary,
            backgroundOpacity: 0.15,
            child: Center(
              child: AppIcon(
                icon: type.icon,
                color: AppColorType.primary,
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.smx),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.medium(
                  type.title,
                  boldText: true,
                  noPadding: true,
                ),
                const SizedBox(height: AppSpacing.xxs),
                AppText.small(
                  type.description,
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationType {
  const _NotificationType({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}
