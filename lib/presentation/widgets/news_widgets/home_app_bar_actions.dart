import 'package:flutter/material.dart';

import 'language_button.dart';
import 'logout_button.dart';
import 'search_button.dart';
import 'theme_switch_button.dart';

class HomeAppBarActions extends StatelessWidget {
  const HomeAppBarActions({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SearchButton(),
        LanguageButton(),
        ThemeSwitchButton(),
        LogoutButton(),
      ],
    );
  }
}
