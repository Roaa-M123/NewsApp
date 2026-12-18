// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'تطبيق الأخبار';

  @override
  String get tabGeneral => 'عام';

  @override
  String get tabBusiness => 'أعمال';

  @override
  String get tabTechnology => 'تكنولوجيا';

  @override
  String get tabFavorites => 'المفضلة';

  @override
  String get titleGeneral => 'الأخبار العامة';

  @override
  String get titleBusiness => 'أخبار الأعمال';

  @override
  String get titleTechnology => 'أخبار التكنولوجيا';

  @override
  String get titleFavorites => 'المفضلة';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get noHeadlines => 'لا توجد أخبار حاليًا.';

  @override
  String get noFavorites =>
      'لا توجد مفضلة بعد.\nاضغط على القلب في أي خبر لحفظه.';

  @override
  String get allCaughtUp => 'لقد قرأت كل الأخبار';

  @override
  String get search => 'بحث';

  @override
  String get searchHint => 'ابحث عن خبر بأي لغة…';

  @override
  String get searchPrompt => 'ابحث عن أي خبر';

  @override
  String get noSearchResults => 'لا توجد نتائج';

  @override
  String get clearSearch => 'مسح';

  @override
  String get sortBy => 'ترتيب حسب';

  @override
  String get sortRelevancy => 'الأكثر صلة';

  @override
  String get sortNewest => 'الأحدث أولًا';

  @override
  String get sortPopularity => 'الأكثر شهرة';

  @override
  String get errNoConnection =>
      'لا يوجد اتصال بالإنترنت. تحقق من الشبكة وحاول مرة أخرى.';

  @override
  String get errTimeout => 'انتهت مهلة الطلب. حاول مرة أخرى.';

  @override
  String get errUnauthorized => 'مفتاح الـ API مفقود أو غير صحيح.';

  @override
  String get errRateLimited => 'طلبات كثيرة جدًا. انتظر قليلًا وحاول مرة أخرى.';

  @override
  String get errMaxResults => 'وصلت للحد الأقصى من النتائج في باقتك.';

  @override
  String get errServer => 'خطأ في الخادم. حاول مرة أخرى لاحقًا.';

  @override
  String get errUnknown => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get articleFallbackTitle => 'خبر';

  @override
  String get readFullArticle => 'اقرأ الخبر كاملًا';

  @override
  String get fullArticleTitle => 'الخبر كاملًا';

  @override
  String get addToFavorites => 'أضف إلى المفضلة';

  @override
  String get removeFromFavorites => 'إزالة من المفضلة';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get changeLanguage => 'العربية / English';

  @override
  String get loginTitle => 'سعداء برؤيتك!';

  @override
  String get loginSubtitle => 'سجّل الدخول لتتابع آخر الأخبار';

  @override
  String get signupTitle => 'أهلًا بك!';

  @override
  String get signupSubtitle => 'أنشئ حسابًا لتبدأ استخدام التطبيق';

  @override
  String get labelName => 'الاسم';

  @override
  String get labelEmail => 'البريد الإلكتروني';

  @override
  String get labelPassword => 'كلمة المرور';

  @override
  String get labelConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get hintName => 'أدخل اسمك';

  @override
  String get hintEmail => 'أدخل بريدك الإلكتروني';

  @override
  String get hintPassword => 'أدخل كلمة المرور';

  @override
  String get hintConfirmPassword => 'أعد إدخال كلمة المرور';

  @override
  String get rememberMe => 'تذكرني';

  @override
  String get logIn => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get noAccount => 'ليس لديك حساب؟';

  @override
  String get haveAccount => 'لديك حساب بالفعل؟';

  @override
  String get valNameRequired => 'الاسم مطلوب';

  @override
  String get valNameShort => 'يجب أن يتكون الاسم من حرفين على الأقل';

  @override
  String get valEmailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get valEmailInvalid => 'أدخل بريدًا إلكترونيًا صحيحًا';

  @override
  String get valPasswordRequired => 'كلمة المرور مطلوبة';

  @override
  String get valPasswordWeak =>
      'يجب أن تحتوي كلمة المرور على 8 أحرف على الأقل،\nوحرف كبير وحرف صغير،\nورقم ورمز خاص';

  @override
  String get valConfirmRequired => 'يرجى تأكيد كلمة المرور';

  @override
  String get valPasswordsMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get authWrongCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة';

  @override
  String get authAccountExists => 'هذا الحساب موجود بالفعل، يرجى تسجيل الدخول';

  @override
  String get skip => 'تخطي';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get onboardingTitle1 => 'نيوز هاب';

  @override
  String get onboardingDesc1 =>
      'بوابتك لأحدث الأخبار والمواضيع الرائجة، بمحتوى مناسب لك في أي وقت وأي مكان';

  @override
  String get onboardingTitle2 => 'أخبار العالم';

  @override
  String get onboardingDesc2 => 'تطبيق يقدّم لك كل أقسام الأخبار من حول العالم';

  @override
  String get onboardingTitle3 => 'أخبار بالتفصيل';

  @override
  String get onboardingDesc3 =>
      'اقرأ الأخبار بالتفصيل من خلال عرض ويب مدمج. ابقَ على اطلاع بسهولة!';

  @override
  String get summarize => 'لخّص بالذكاء الاصطناعي';

  @override
  String get aiSummary => 'ملخص الذكاء الاصطناعي';

  @override
  String get authWeakPassword => 'كلمة المرور ضعيفة جدًا';

  @override
  String get authInvalidEmail => 'البريد الإلكتروني غير صالح';

  @override
  String get authNetwork => 'خطأ في الشبكة. تحقق من الاتصال وحاول مرة أخرى';

  @override
  String get authTooManyRequests => 'محاولات كثيرة. حاول مرة أخرى لاحقًا';

  @override
  String get authUnknown => 'حدث خطأ ما. حاول مرة أخرى';
}
