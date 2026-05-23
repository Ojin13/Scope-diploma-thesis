import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/counter/app_number_counter.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class SilverAmount extends StatelessWidget {
  const SilverAmount({
    super.key,
    this.staticLabel = false,
    this.coinSize,
    this.customLabel,
    this.customSilverAmount,
  });

  final bool staticLabel;
  final double? coinSize;
  final Widget? customLabel;
  final int? customSilverAmount;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthBlocState>(
      builder: (context, state) {
        return Row(
          children: [
            AppImage.asset(
              assetPath: 'lib/app/assets/images/silver_coin.png',
              width: coinSize ?? AppSpacing.md,
            ),
            const SizedBox(width: AppSpacing.xs),
            if (customLabel != null) ...[
              customLabel!,
            ] else ...[
              if (staticLabel) ...[
                AppText.body(
                  '${state.currentUser?.silverAmount ?? 0}',
                  boldText: true,
                ),
              ] else ...[
                AppNumberCounter(
                  value:
                      customSilverAmount ??
                      state.currentUser?.silverAmount ??
                      0,
                  textStyle: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ],
        );
      },
    );
  }
}
