import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import '../../../core/assets_file/lottie_paths.dart';
import '../../controllers/auth_cubit/auth_cubit.dart';
import '../../controllers/locale_cubit/locale_cubit.dart';
import '../../controllers/theme_cubit/theme_cubit.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    // The cubit picks the next route from what's saved locally.
    _timer = Timer(
      const Duration(seconds: 7),
          () => context.read<AuthCubit>().resolveStartRoute(),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthRouteResolved) {
          // Load the signed-in user's saved theme and language.
          context.read<ThemeCubit>().load();
          context.read<LocaleCubit>().load();
          context.go(state.route);
        }
      },
      child: Scaffold(
        body: Center(
          child: Lottie.asset(
            LottieAssets.splash,
            width: (MediaQuery.sizeOf(context).shortestSide * 0.7)
                .clamp(200.0, 420.0),
          ),
        ),
      ),
    );
  }
}
