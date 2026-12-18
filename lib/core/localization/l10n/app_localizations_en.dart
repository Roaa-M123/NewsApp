// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'NewsApp';

  @override
  String get tabGeneral => 'General';

  @override
  String get tabBusiness => 'Business';

  @override
  String get tabTechnology => 'Technology';

  @override
  String get tabFavorites => 'Favorites';

  @override
  String get titleGeneral => 'General News';

  @override
  String get titleBusiness => 'Business News';

  @override
  String get titleTechnology => 'Technology News';

  @override
  String get titleFavorites => 'Favorites';

  @override
  String get tryAgain => 'Try again';

  @override
  String get noHeadlines => 'No headlines found right now.';

  @override
  String get noFavorites =>
      'No favorites yet.\nTap the heart on an article to save it.';

  @override
  String get allCaughtUp => 'You\'re all caught up';

  @override
  String get search => 'Search';

  @override
  String get searchHint => 'Search news in any language…';

  @override
  String get searchPrompt => 'Search for any news story';

  @override
  String get noSearchResults => 'No results found';

  @override
  String get clearSearch => 'Clear';

  @override
  String get sortBy => 'Sort by';

  @override
  String get sortRelevancy => 'Most relevant';

  @override
  String get sortNewest => 'Newest first';

  @override
  String get sortPopularity => 'Most popular';

  @override
  String get errNoConnection =>
      'No internet connection. Check your network and try again.';

  @override
  String get errTimeout => 'The request timed out. Please try again.';

  @override
  String get errUnauthorized => 'The API key is missing or invalid.';

  @override
  String get errRateLimited =>
      'Too many requests. Please wait a moment and try again.';

  @override
  String get errMaxResults =>
      'You have reached the maximum number of results for your plan.';

  @override
  String get errServer => 'Server error. Please try again later.';

  @override
  String get errUnknown => 'Something went wrong. Please try again.';

  @override
  String get articleFallbackTitle => 'Article';

  @override
  String get readFullArticle => 'Read full article';

  @override
  String get fullArticleTitle => 'Full article';

  @override
  String get addToFavorites => 'Add to favorites';

  @override
  String get removeFromFavorites => 'Remove from favorites';

  @override
  String get logout => 'Log out';

  @override
  String get changeLanguage => 'العربية / English';

  @override
  String get loginTitle => 'Good to see you!';

  @override
  String get loginSubtitle => 'Log in to catch up on the latest news';

  @override
  String get signupTitle => 'Welcome!';

  @override
  String get signupSubtitle => 'Create an account to start reading';

  @override
  String get labelName => 'Name';

  @override
  String get labelEmail => 'Email';

  @override
  String get labelPassword => 'Password';

  @override
  String get labelConfirmPassword => 'Confirm Password';

  @override
  String get hintName => 'Enter your name';

  @override
  String get hintEmail => 'Enter your email';

  @override
  String get hintPassword => 'Enter your password';

  @override
  String get hintConfirmPassword => 'Confirm your password';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get logIn => 'Log In';

  @override
  String get signUp => 'Sign Up';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get valNameRequired => 'Name is required';

  @override
  String get valNameShort => 'Name must be at least 2 characters';

  @override
  String get valEmailRequired => 'Email is required';

  @override
  String get valEmailInvalid => 'Please enter a valid email address';

  @override
  String get valPasswordRequired => 'Password is required';

  @override
  String get valPasswordWeak =>
      'Password must contain at least 8 characters,an uppercase letter, a lowercase letter,a number, and a special character';

  @override
  String get valConfirmRequired => 'Please confirm your password';

  @override
  String get valPasswordsMismatch => 'Passwords do not match';

  @override
  String get authWrongCredentials => 'Wrong email or password';

  @override
  String get authAccountExists => 'This account already exists, please log in';

  @override
  String get skip => 'Skip';

  @override
  String get getStarted => 'Get Started';

  @override
  String get onboardingTitle1 => 'NewsHub';

  @override
  String get onboardingDesc1 =>
      'Breaking news and trending stories, wherever you are.';

  @override
  String get onboardingTitle2 => 'Global News';

  @override
  String get onboardingDesc2 =>
      'Headlines from around the world, in every category.';

  @override
  String get onboardingTitle3 => 'Detailed News';

  @override
  String get onboardingDesc3 =>
      'Open any article and read it in full without leaving the app.';

  @override
  String get summarize => 'Summarize with AI';

  @override
  String get aiSummary => 'AI summary';

  @override
  String get authWeakPassword => 'The password is too weak';

  @override
  String get authInvalidEmail => 'The email address is not valid';

  @override
  String get authNetwork =>
      'Network error. Check your connection and try again';

  @override
  String get authTooManyRequests => 'Too many attempts. Please try again later';

  @override
  String get authUnknown => 'Something went wrong. Please try again';
}
