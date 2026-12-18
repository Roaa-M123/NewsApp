import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/app_router/screens_name.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../../controllers/auth_cubit/auth_cubit.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: AppLocalizations.of(context)!.logout,
      icon: const Icon(Icons.logout),
      onPressed: () async {
        await context.read<AuthCubit>().logout();
        if (context.mounted) context.go(ScreensName.loginScreen);
      },
    );
  }
}
