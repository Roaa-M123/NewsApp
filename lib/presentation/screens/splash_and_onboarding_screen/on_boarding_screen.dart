import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../core/app_router/screens_name.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../../controllers/auth_cubit/auth_cubit.dart';
import '../../widgets/onboarding_widgets/on_boarding_page_content.dart';
import 'on_boarding_data.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _finish() => context.read<AuthCubit>().finishOnBoarding();

  void _next() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final pages = buildOnBoardingPages(l10n);
    final isLastPage = _currentPage == pages.length - 1;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is OnBoardingFinished) context.go(ScreensName.loginScreen);
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(
                height: 56,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: isLastPage
                      ? null
                      : TextButton(onPressed: _finish, child: Text(l10n.skip)),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: pages.length,
                  onPageChanged: (index) => setState(() => _currentPage = index),
                  itemBuilder: (context, index) =>
                      OnBoardingPageContent(page: pages[index]),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: isLastPage
                    ? ElevatedButton(
                  onPressed: _finish,
                  child: Text(l10n.getStarted),
                )
                    : Column(
                  children: [
                    IconButton.filled(
                      onPressed: _next,
                      icon: const Icon(Icons.arrow_forward),
                    ),
                    const SizedBox(height: 24),
                    SmoothPageIndicator(
                      controller: _pageController,
                      count: pages.length,
                      effect: WormEffect(
                        spacing: 10,
                        dotHeight: 8,
                        dotWidth: 20,
                        dotColor: colors.primary.withValues(alpha: 0.2),
                        activeDotColor: colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
