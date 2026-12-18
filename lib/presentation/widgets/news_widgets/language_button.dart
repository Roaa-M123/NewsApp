import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../../controllers/locale_cubit/locale_cubit.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: AppLocalizations.of(context)!.changeLanguage,
      icon: const Icon(Icons.translate),
      onPressed: () => context.read<LocaleCubit>().toggleLanguage(),
    );
  }
}
