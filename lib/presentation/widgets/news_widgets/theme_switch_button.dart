import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../controllers/theme_cubit/theme_cubit.dart';
class ThemeSwitchButton extends StatelessWidget {
  const ThemeSwitchButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, mode) {
        return Tooltip(
          message: mode == ThemeMode.dark
              ? "Switch to light mode"
              : "Switch to dark mode",
          child: Switch.adaptive(
            value: mode == ThemeMode.dark,
            onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
          ),
        );
      },
    );
  }
}