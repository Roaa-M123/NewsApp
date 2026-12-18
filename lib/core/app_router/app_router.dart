import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entity/news_entity/news_entity.dart';
import '../../domain/base_repository/settings_base_repository/settings_base_repository.dart';
import '../../presentation/screens/details_screen/article_details.dart';
import '../../presentation/controllers/search_cubit/search_cubit.dart';
import '../../presentation/screens/home_screens/layout_screen.dart';
import '../../presentation/screens/home_screens/search_screen.dart';
import '../../presentation/screens/auth_screens/login_screen.dart';
import '../../presentation/screens/auth_screens/signup_screen.dart';
import '../../presentation/screens/splash_and_onboarding_screen/splash_screen.dart';
import '../../presentation/screens/splash_and_onboarding_screen/on_boarding_screen.dart';
import '../../presentation/screens/details_screen/web_view_news.dart';
import '../../domain/base_repository/auth_base_repository/auth_base_repository.dart';
import '../service_locator/service_locator.dart';
import 'screens_name.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: ScreensName.splashScreen,
    redirect: _guard,
    routes: [
      GoRoute(
        path: ScreensName.splashScreen,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: ScreensName.onBoardingScreen,
        builder: (context, state) => const OnBoardingScreen(),
      ),
      GoRoute(
        path: ScreensName.loginScreen,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: ScreensName.signupScreen,
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: ScreensName.appLayout,
        builder: (context, state) => const NewsAppLayoutScreen(),
      ),
      GoRoute(
        path: ScreensName.searchScreen,
        // The cubit is created here and closed when the page is left.
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<SearchCubit>(),
          child: const SearchScreen(),
        ),
      ),
      GoRoute(
        path: ScreensName.articleDetailsScreen,
        redirect: (context, state) =>
            state.extra is NewsEntity ? null : ScreensName.appLayout,
        pageBuilder: (context, state) {
          final article = state.extra;
          return CustomTransitionPage(
            key: state.pageKey,
            transitionDuration: const Duration(milliseconds: 500),
            reverseTransitionDuration: const Duration(milliseconds: 500),
            // If `extra` was lost (browser refresh), show an empty screen
            // while the redirect above sends the user to the Home screen.
            child: article is NewsEntity
                ? ArticleDetailsScreen(article: article)
                : const Scaffold(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
          );
        },
      ),GoRoute(
        path: ScreensName.webViewScreen,
        redirect: (context, state) =>
        state.extra is String ? null : ScreensName.appLayout,
        builder: (context, state) {
          final url = state.extra;
          return url is String ? WebViewScreen(url: url) : const Scaffold();
        },
      ),
    ],
  );

  static String? _guard(BuildContext context, GoRouterState state) {
    final location = state.matchedLocation;

    // The splash screen is always allowed; it decides the next step.
    if (location == ScreensName.splashScreen) return null;

    // 1) Onboarding not seen yet: only the onboarding screen is allowed.
    if (!getIt<SettingsBaseRepository>().hasSeenOnBoarding) {
      return location == ScreensName.onBoardingScreen
          ? null
          : ScreensName.onBoardingScreen;
    }

    final isAuthScreen =
        location == ScreensName.loginScreen ||
        location == ScreensName.signupScreen;

    // 2) Onboarding seen but not logged in: only Login and Sign Up.
    if (!getIt<AuthBaseRepository>().isLoggedIn) {
      return isAuthScreen ? null : ScreensName.loginScreen;
    }

    // 3) Logged in: no way back to onboarding, Login or Sign Up.
    if (isAuthScreen || location == ScreensName.onBoardingScreen) {
      return ScreensName.appLayout;
    }

    return null;
  }
}
