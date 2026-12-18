import '../../../core/assets_file/images_paths.dart';
import '../../../core/assets_file/lottie_paths.dart';
import '../../../core/localization/l10n/app_localizations.dart';

class OnBoardingPageData {
  final String title;
  final String description;
  final String assetPath;
  final bool isLottie;

  const OnBoardingPageData({
    required this.title,
    required this.description,
    required this.assetPath,
    this.isLottie = false,
  });
}

List<OnBoardingPageData> buildOnBoardingPages(AppLocalizations l10n) {
  return [
    OnBoardingPageData(
      title: l10n.onboardingTitle1,
      description: l10n.onboardingDesc1,
      assetPath: AppImages.onboardingOne,
    ),
    OnBoardingPageData(
      title: l10n.onboardingTitle2,
      description: l10n.onboardingDesc2,
      assetPath: AppImages.globalNews,
    ),
    OnBoardingPageData(
      title: l10n.onboardingTitle3,
      description: l10n.onboardingDesc3,
      assetPath: LottieAssets.onboardingThree,
      isLottie: true,
    ),
  ];
}
