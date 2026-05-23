import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/connectivity/connectivity_bloc.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/settings/presentation/global_bloc/settings_bloc.dart';
import 'package:scope/features/settings/presentation/widgets/delete_account_dialog.dart';
import 'package:scope/features/settings/presentation/widgets/delete_oauth_account_dialog.dart';
import 'package:scope/features/settings/presentation/widgets/reset_account_dialog.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class SettingsAccountPage extends StatefulWidget {
  const SettingsAccountPage({super.key});

  @override
  State<SettingsAccountPage> createState() => _SettingsAccountPageState();
}

class _SettingsAccountPageState extends State<SettingsAccountPage> {
  static const _usernameControl = 'username';
  late final FormGroup _form;
  bool _formSeeded = false;
  String _lastSavedUsername = '';

  @override
  void initState() {
    super.initState();
    final currentUsername =
        context.read<AuthBloc>().state.currentUser?.userName ?? '';
    _lastSavedUsername = currentUsername;
    _formSeeded = true;
    _form = FormGroup({
      _usernameControl: FormControl<String>(
        value: currentUsername,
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
    return PageRoot(
      title: 'Your Account',
      body: BlocConsumer<AuthBloc, AuthBlocState>(
        listener: (context, state) {
          if (!_formSeeded && state.currentUser != null) {
            final username = state.currentUser!.userName;
            _form.control(_usernameControl).value = username;
            _lastSavedUsername = username;
            _formSeeded = true;
          }
        },
        builder: (context, state) {
          final user = state.currentUser;
          if (user == null) {
            return _buildLogoutSection();
          }

          final isAnonymous = user.isAnonymous;

          return SingleChildScrollView(
            padding: const EdgeInsets.only(top: AppSpacing.smx),
            child: Column(
              children: [
                _buildUsernameSection(),

                const SizedBox(height: AppSpacing.smx),
                _buildAuthProviderSection(
                  isAnonymous: isAnonymous,
                  hasPasswordProvider: state.hasPasswordProvider,
                  hasGoogleProvider: state.hasGoogleProvider,
                  hasAppleProvider: state.hasAppleProvider,
                ),
                const SizedBox(height: AppSpacing.md),

                if (!isAnonymous) ...[
                  _buildEmailSection(
                    email: user.email,
                    isAnonymous: isAnonymous,
                  ),
                  const SizedBox(height: AppSpacing.smx),
                ],

                if (isAnonymous) ...[
                  _buildLinkAccountSection(),
                ] else ...[
                  _buildLogoutSection(),
                ],

                BlocBuilder<ConnectivityBloc, ConnectivityBlocState>(
                  builder: (context, connectivityState) {
                    if (!connectivityState.isConnected) {
                      return const SizedBox.shrink();
                    }
                    return Column(
                      children: [
                        const SizedBox(height: AppSpacing.lg),
                        _buildDangerZone(
                          isAnonymous: isAnonymous,
                          hasPasswordProvider: state.hasPasswordProvider,
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmailSection({
    required String email,
    required bool isAnonymous,
  }) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      minWidth: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppIcon(
                icon: Icons.alternate_email_rounded,
                color: AppColorType.primary,
                size: AppSpacing.md,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.body('Email', boldText: true),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          AppContainer(
            backgroundColor: AppColorType.inputColor,
            padding: const EdgeInsets.all(AppSpacing.smx),
            minWidth: double.infinity,
            child: AppText.medium(
              isAnonymous ? 'No email (anonymous account)' : email,
              colorType: AppColorType.textDark,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.xs),
            child: AppText.small(
              'Currently there is no way to change your email address.',
              colorType: AppColorType.textLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAuthProviderSection({
    required bool isAnonymous,
    required bool hasPasswordProvider,
    required bool hasGoogleProvider,
    required bool hasAppleProvider,
  }) {
    final ({IconData icon, String label}) providerInfo;

    if (isAnonymous) {
      providerInfo = (icon: Icons.person_outline, label: 'Anonymous');
    } else if (hasGoogleProvider) {
      providerInfo = (
        icon: Icons.g_mobiledata_rounded,
        label: 'Google Sign-In',
      );
    } else if (hasAppleProvider) {
      providerInfo = (icon: Icons.apple_rounded, label: 'Apple ID');
    } else if (hasPasswordProvider) {
      providerInfo = (icon: Icons.email_outlined, label: 'Email & Password');
    } else {
      providerInfo = (icon: Icons.account_circle_outlined, label: 'Unknown');
    }

    return AppContainer(
      backgroundColor: AppColorType.container,
      minWidth: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppIcon(
                icon: Icons.login_rounded,
                color: AppColorType.primary,
                size: AppSpacing.md,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.body('Sign-in Method', boldText: true),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          AppContainer(
            backgroundColor: AppColorType.inputColor,
            padding: const EdgeInsets.all(AppSpacing.sm),
            minWidth: double.infinity,
            child: Row(
              children: [
                AppIcon(
                  icon: providerInfo.icon,
                  color: AppColorType.textDark,
                  size: AppSpacing.md,
                ),
                const SizedBox(width: AppSpacing.sm),
                AppText.medium(
                  providerInfo.label,
                  colorType: AppColorType.textDark,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.xs),
            child: AppText.small(
              isAnonymous
                  ? 'You are currently signed in with an anonymous account. Your data is only stored locally on this device. If you uninstall the app, you will lose all your data. Create an account to save your data and access it across multiple devices.'
                  : 'This is the method you use to sign in to your account.',
              colorType: AppColorType.textLight,
            ),
          ),
        ],
      ),
    );
  }

  void _onUsernameChanged(String? value) {
    if (value == null || value.isEmpty || value == _lastSavedUsername) {
      return;
    }
    _lastSavedUsername = value;
    context.read<SettingsBloc>().add(
      SettingsBlocEvent.updateUsername(username: value),
    );
  }

  Widget _buildUsernameSection() {
    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: ReactiveForm(
        formGroup: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const AppIcon(
                  icon: Icons.person_outline_rounded,
                  color: AppColorType.primary,
                  size: AppSpacing.md,
                ),
                const SizedBox(width: AppSpacing.sm),
                AppText.body('Username', boldText: true),
              ],
            ),

            const SizedBox(height: AppSpacing.sm),
            ReactiveAppTextField(
              formControlName: _usernameControl,
              labelText: 'Username',
              maxLines: 1,
              onChange: _onUsernameChanged,
              validationMessages: {
                ValidationMessage.required: (_) => 'Username is required',
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            Padding(
              padding: const EdgeInsets.only(left: AppSpacing.xs),
              child: AppText.small(
                'This is the name that will be displayed to other users.',
                colorType: AppColorType.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutSection() {
    return MenuCardWithColorIcon(
      icon: Icons.logout,
      title: 'Sign Out',
      description: 'Log out of your account on this device',
      onTap: _showLogoutConfirmation,
      iconBackgroundColor: AppColorType.ternaryTransparent,
      iconColor: AppColorType.ternary,
      backgroundColor: AppColorType.container,
    );
  }

  Widget _buildLinkAccountSection() {
    return MenuCardWithColorIcon(
      icon: Icons.person_add_rounded,
      title: 'Create Account',
      description:
          'Link your anonymous guest account to a full account to access all features of this app',
      onTap: () {
        const LinkAccountRoute().push<void>(context);
      },
      backgroundColor: AppColorType.container,
    );
  }

  Widget _buildDangerZone({
    required bool isAnonymous,
    required bool hasPasswordProvider,
  }) {
    return AppDropdown(
      dropdownTitle: 'Danger Zone',
      initiallyExpanded: false,
      leftIcon: Icons.warning_rounded,
      titleColor: AppColorType.errorLight,
      arrowColor: AppColorType.errorLight,
      children: [
        if (!isAnonymous) ...[
          MenuCardWithColorIcon(
            icon: Icons.refresh_rounded,
            title: 'Reset Account',
            description:
                'This will delete all your data but keep your account. '
                'You can use this if you want to start fresh without '
                'creating a new account.',
            onTap: () => _showResetAccountConfirmation(
              hasPasswordProvider: hasPasswordProvider,
            ),
            iconBackgroundColor: AppColorType.errorTransparent,
            iconColor: AppColorType.errorLight,
            titleColor: AppColorType.errorLight,
          ),

          const SizedBox(height: AppSpacing.sm),
        ],

        MenuCardWithColorIcon(
          icon: Icons.delete_forever,
          title: 'Delete Account',
          description: 'Permanently delete your account and all data',
          onTap: () => _showDeleteAccountConfirmation(
            isAnonymous: isAnonymous,
            hasPasswordProvider: hasPasswordProvider,
          ),
          iconBackgroundColor: AppColorType.errorTransparent,
          iconColor: AppColorType.errorLight,
          titleColor: AppColorType.errorLight,
        ),
      ],
    );
  }

  Future<void> _showLogoutConfirmation() async {
    final firstConfirmed = await _showConfirmationModal(
      title: 'Sign Out?',
      message:
          "If you don't have a recovery code saved, you won't be able to "
          'log back in because there will be no way to decrypt your data.\n\n'
          'Make sure you have your recovery code before signing out.',
      confirmText: 'Continue',
    );
    if (!firstConfirmed || !mounted) {
      return;
    }

    await Future<void>.delayed(const Duration(seconds: 1));
    if (!mounted) {
      return;
    }

    final secondConfirmed = await _showConfirmationModal(
      title: 'Are you sure?',
      message:
          'You are about to sign out. This action will log you out of '
          'your account on this device.',
      confirmText: 'Sign Out',
      isDestructive: true,
    );
    if (!secondConfirmed || !mounted) {
      return;
    }

    context.read<AuthBloc>().add(const AuthBlocEvent.signOut());
  }

  Future<void> _showDeleteAccountConfirmation({
    required bool isAnonymous,
    required bool hasPasswordProvider,
  }) async {
    final firstConfirmed = await _showConfirmationModal(
      title: 'Delete Account?',
      message:
          'This will permanently delete your account and all associated data. '
          'This action cannot be undone.',
      confirmText: 'Continue',
    );
    if (!firstConfirmed || !mounted) {
      return;
    }

    await Future<void>.delayed(const Duration(seconds: 1));
    if (!mounted) {
      return;
    }

    final secondConfirmed = await _showConfirmationModal(
      title: 'Are you absolutely sure?',
      message:
          'All your data will be permanently deleted. There is no way to '
          'recover your account after this.',
      confirmText: 'Delete My Account',
      isDestructive: true,
    );
    if (!secondConfirmed || !mounted) {
      return;
    }

    if (isAnonymous) {
      context.read<AuthBloc>().add(
        const AuthBlocEvent.deleteAnonymousAccount(),
      );
    } else if (hasPasswordProvider) {
      await ModalService.showModal<void>(
        modal: const DeleteAccountDialog(),
      );
    } else {
      await ModalService.showModal<void>(
        modal: const DeleteOAuthAccountDialog(),
      );
    }
  }

  Future<void> _showResetAccountConfirmation({
    required bool hasPasswordProvider,
  }) async {
    final firstConfirmed = await _showConfirmationModal(
      title: 'Reset Account?',
      message:
          'This will delete all your data but keep your account. '
          'All habits, goals, tasks, journals, and game progression '
          'will be permanently deleted.',
      confirmText: 'Continue',
    );
    if (!firstConfirmed || !mounted) {
      return;
    }

    await Future<void>.delayed(const Duration(seconds: 1));
    if (!mounted) {
      return;
    }

    final secondConfirmed = await _showConfirmationModal(
      title: 'Are you absolutely sure?',
      message:
          'All your progress will be permanently deleted. '
          'Your account will be kept but you will start completely fresh.',
      confirmText: 'Reset My Account',
      isDestructive: true,
    );
    if (!secondConfirmed || !mounted) {
      return;
    }

    if (hasPasswordProvider) {
      await ModalService.showModal<void>(
        modal: const ResetAccountDialog(),
      );
    } else {
      // OAuth users reauth via provider popup inside the use-case
      context.read<AuthBloc>().add(const AuthBlocEvent.resetAccount());
    }
  }

  Future<bool> _showConfirmationModal({
    required String title,
    required String message,
    required String confirmText,
    bool isDestructive = false,
  }) async {
    final result = await ModalService.showModal<bool>(
      modal: Builder(
        builder: (dialogContext) {
          return BaseModal(
            showCloseButton: false,
            title: title,
            content: AppText.body(message, colorType: AppColorType.textDark),
            actions: [
              AppButton.text(
                text: 'Cancel',
                onPressed: () => dialogContext.pop(false),
              ),
              AppButton.text(
                text: confirmText,
                textColor: isDestructive
                    ? AppColorType.error
                    : AppColorType.primary,
                boldText: true,
                onPressed: () => dialogContext.pop(true),
              ),
            ],
          );
        },
      ),
    );
    return result ?? false;
  }
}
