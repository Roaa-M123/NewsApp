import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/app_router/screens_name.dart';
import '../../../core/localization/helpers/l10n_extensions.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../../controllers/auth_cubit/auth_cubit.dart';

/// Navigates home on success and shows a snack bar on failure.
class AuthResultListener extends StatelessWidget {
  const AuthResultListener({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          context.go(ScreensName.appLayout);
        } else if (state is AuthFailure) {
          final message = state.type.message(AppLocalizations.of(context)!);
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(message)));
        }
      },
      child: child,
    );
  }
}
