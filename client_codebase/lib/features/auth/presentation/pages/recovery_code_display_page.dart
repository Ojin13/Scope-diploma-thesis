import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/app_router.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/app/services/recovery_code_holder.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/checklist/presentation/global_bloc/checklist_bloc.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_item_type.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class RecoveryCodeDisplayPage extends StatefulWidget {
  const RecoveryCodeDisplayPage({super.key});

  @override
  State<RecoveryCodeDisplayPage> createState() =>
      _RecoveryCodeDisplayPageState();
}

class _RecoveryCodeDisplayPageState extends State<RecoveryCodeDisplayPage> {
  late final RecoveryCodeHolder _holder;
  late final bool _isPostRecovery;
  bool _confirmed = false;

  @override
  void initState() {
    super.initState();
    _holder = getIt<RecoveryCodeHolder>();
    _isPostRecovery = _holder.isPostRecovery;
  }

  @override
  void dispose() {
    // don't clear the holder here, a GoRouter refresh can dispose and rebuild
    // the widget, which would wipe the code before the new instance reads it.
    // _onContinue clears it when the flow actually finishes.
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final holderCode = _holder.recoveryCode;
    if (_isPostRecovery && holderCode != null) {
      return PageRoot(
        title: 'New Recovery Code',
        showCancelIcon: true,
        body: _buildCodeContent(holderCode),
      );
    }

    return BlocConsumer<AuthBloc, AuthBlocState>(
      listenWhen: (prev, curr) =>
          prev.newRecoveryCode != curr.newRecoveryCode &&
          curr.newRecoveryCode != null,
      listener: (context, state) {
        // keep it in the holder in case bloc state gets cleared mid-flow
        if (state.newRecoveryCode != null) {
          _holder.set(state.newRecoveryCode!);
          context.read<AuthBloc>().add(
            const AuthBlocEvent.clearNewRecoveryCode(),
          );
        }
      },
      builder: (context, state) {
        final code = _holder.recoveryCode ?? state.newRecoveryCode;
        final isLoading = state.isRegeneratingRecoveryCode;

        return PageRoot(
          title: 'New Recovery Code',
          showCancelIcon: !isLoading,
          body: _buildBody(code: code, isLoading: isLoading),
        );
      },
    );
  }

  Widget _buildBody({required String? code, required bool isLoading}) {
    if (code != null) {
      return _buildCodeContent(code);
    }

    if (isLoading) {
      return const Center(
        child: AppLoader(
          loadingMessage: 'Generating new recovery code...',
        ),
      );
    }

    return _buildInitialContent();
  }

  Widget _buildInitialContent() {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.xxl * 2,
        bottom: AppSpacing.xl,
        left: AppSpacing.xl,
        right: AppSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppIcon(
            icon: Icons.lock,
            color: AppColorType.primary,
            size: 75,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppText.title(
            'New Recovery Code',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppText.body(
            'A recovery code lets you restore your encrypted data '
            'if you lose access to all your devices. '
            'Keep it somewhere safe.',
            textAlign: TextAlign.center,
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppButton.largePrimary(
            text: 'Generate New Recovery Code',
            onPressed: _showConfirmationDialog,
          ),
        ],
      ),
    );
  }

  Widget _buildCodeContent(String code) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(
        top: AppSpacing.lg,
        bottom: AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AppIcon(
            icon: Icons.lock,
            color: AppColorType.primary,
            size: 75,
          ),
          const SizedBox(height: AppSpacing.lg),

          if (_isPostRecovery) ...[
            AppContainer(
              backgroundColor: AppColorType.primaryTransparent,
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppIcon(
                    icon: Icons.info_outline,
                    color: AppColorType.primary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: AppText.body(
                      'For your security, the recovery code you just used has '
                      'been invalidated. Save this new recovery code - '
                      "it's the only one that will work from now on.",
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],

          AppContainer(
            backgroundColor: AppColorType.container,
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Column(
              children: [
                SelectableText(
                  code,
                  style: AppTextStyles.bodyBig.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          Align(
            child: AppButton.text(
              text: 'Copy to Clipboard',
              icon: Icons.copy,
              iconPadding: const EdgeInsetsGeometry.only(right: AppSpacing.sm),
              onPressed: () => _copyToClipboard(code),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),
          const Divider(),
          const SizedBox(height: AppSpacing.lg),

          AppContainer(
            onTap: () => setState(() => _confirmed = !_confirmed),
            backgroundColor: AppColorType.transparent,
            child: Row(
              children: [
                AppCheckbox(
                  value: _confirmed,
                  onChanged: (value) =>
                      setState(() => _confirmed = value ?? false),
                ),
                const SizedBox(width: AppSpacing.xxs),
                Expanded(
                  child: AppText.body(
                    'I have saved my new recovery code.',
                  ),
                ),
              ],
            ),
          ),

          AppButton.largePrimary(
            text: 'Continue',
            disabled: !_confirmed,
            onPressed: _onContinue,
          ),
        ],
      ),
    );
  }

  Future<void> _showConfirmationDialog() async {
    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: 'Are you sure?',
        content: AppText.body(
          'This will invalidate your current recovery code. '
          'If you have saved it somewhere, it will no longer work. '
          'Are you sure you want to continue?',
          colorType: AppColorType.textLight,
        ),
        actions: [
          AppButton.text(
            text: 'Cancel',
            onPressed: () => Navigator.of(
              AppRouter.rootContext,
            ).pop(false),
          ),
          AppButton.text(
            text: 'Generate New Code',
            textColor: AppColorType.primary,
            boldText: true,
            onPressed: () => Navigator.of(
              AppRouter.rootContext,
            ).pop(true),
          ),
        ],
      ),
    );

    if ((confirmed ?? false) && mounted) {
      context.read<AuthBloc>().add(
        const AuthBlocEvent.regenerateRecoveryCode(),
      );
    }
  }

  Future<void> _copyToClipboard(String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    getIt<SnackBarService>().showSnackBar(
      message: 'Recovery code copied to clipboard',
      type: SnackBarType.success,
    );

    if (mounted) {
      context.read<ChecklistBloc>().add(
        const ChecklistBlocEvent.completeItem(
          ChecklistItemType.saveRecoveryKey,
        ),
      );
    }
  }

  void _onContinue() {
    _holder.clear();
    if (_isPostRecovery) {
      getIt<AuthBloc>().add(const AuthBlocEvent.encryptionKeyRecovered());
      getIt<SnackBarService>().showSnackBar(
        message: 'Encryption key restored successfully!',
        type: SnackBarType.success,
      );
      const PostRecoverySyncRoute(isRecovery: true).go(context);
    } else {
      context.pop();
    }
  }
}
