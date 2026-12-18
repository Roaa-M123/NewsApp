import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../screens/splash_and_onboarding_screen/on_boarding_data.dart';

class OnBoardingPageContent extends StatelessWidget {
  const OnBoardingPageContent({super.key, required this.page});

  final OnBoardingPageData page;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final imageHeight = (constraints.maxHeight * 0.45).clamp(120.0, 360.0);
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          // Center keeps the text column in the middle on tablets and web.
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
                maxWidth: 560,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: imageHeight,
                    width: double.infinity,
                    child: page.isLottie
                        ? Lottie.asset(page.assetPath, fit: BoxFit.contain)
                        : Image.asset(page.assetPath, fit: BoxFit.contain),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    page.title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    page.description,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
