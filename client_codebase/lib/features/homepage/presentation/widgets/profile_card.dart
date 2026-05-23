import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/profile/presentation/widgets/app_circle_avatar.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthBlocState>(
      builder: (context, state) {
        return AppContainer(
          onTap: () {
            const EquipmentRoute().push<void>(context);
          },
          height: 75,
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Row(
            children: [
              AppUserAvatar(user: state.currentUser),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppText.body(
                            state.currentUser?.userName ?? 'Unknown User',
                            bigBody: true,
                            boldText: true,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          AppText.body(
                            'Profile settings',
                            colorType: AppColorType.textLight,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: AppSpacing.md),

                    const AppIcon(
                      icon: Icons.chevron_right_rounded,
                      color: AppColorType.textLight,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
