import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/widgets/auth_form_content.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key, this.initialMode = AuthFormMode.register});

  final AuthFormMode initialMode;

  static const String modeQueryKey = 'mode';
  static const String loginModeValue = 'login';
  static const String registerModeValue = 'register';

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      noAppBar: true,
      includePadding: false,
      body: AuthFormContent(
        initialMode: initialMode,
        onForgotPassword: () {
          const ForgotPasswordRoute().push<void>(context);
        },
      ),
    );
  }
}
