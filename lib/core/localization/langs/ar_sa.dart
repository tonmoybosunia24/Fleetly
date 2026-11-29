import 'package:fleetly/core/utils/app_strings.dart';

/// Arabic (Saudi Arabia) translations, keyed by [AppStrings].
const Map<String, String> arSA = {
  AppStrings.appName: 'Fleetly',
  AppStrings.splashTitle: 'Fleetly',
  AppStrings.splashTagline: 'إيجار  •  رحلات  •  أرباح — كل شيء في مكان واحد',
  AppStrings.splashVersion: 'الإصدار @version',

  // Onboarding
  AppStrings.onboardingSkip: 'تخطي',
  AppStrings.onboardingNext: 'التالي',
  AppStrings.onboardingGetStarted: 'ابدأ الآن',
  AppStrings.onboardingTitle1: 'مرحباً بك',
  AppStrings.onboardingDesc1: 'كل ما تحتاجه للبدء، في مكان واحد.',
  AppStrings.onboardingTitle2: 'ابقَ على اطلاع',
  AppStrings.onboardingDesc2: 'احصل على إشعارات فورية حتى لا يفوتك أي شيء مهم.',
  AppStrings.onboardingTitle3: 'اجعله خاصاً بك',
  AppStrings.onboardingDesc3: 'خصّص الإعدادات لتناسب طريقة عملك.',

  // Login
  AppStrings.loginTitle: 'مرحباً بعودتك!',
  AppStrings.loginEmailHint: 'أدخل بريدك الإلكتروني',
  AppStrings.loginPasswordHint: 'أدخل كلمة المرور',
  AppStrings.loginRememberMe: 'تذكرني',
  AppStrings.loginSignIn: 'تسجيل الدخول',
  AppStrings.loginForgotPassword: 'نسيت كلمة المرور؟',
  AppStrings.loginOrContinueWith: 'أو المتابعة باستخدام',
  AppStrings.loginNoAccount: 'ليس لديك حساب؟',
  AppStrings.loginSignUp: 'إنشاء حساب',

  // Main screen tabs and header
  AppStrings.navHome: 'الرئيسية',
  AppStrings.navGarage: 'المرآب',
  AppStrings.navRentals: 'الإيجارات',
  AppStrings.navReports: 'التقارير',
  AppStrings.navSettings: 'الإعدادات',
  AppStrings.navNotifications: 'الإشعارات',
  AppStrings.mainWelcome: 'مرحبًا',

  // Coming soon
  AppStrings.comingSoon: 'قريبًا',
  AppStrings.comingSoonMessage: 'نعمل على هذا. عد قريبًا.',

  // Profile
  AppStrings.settingsAccountSettings: 'إعدادات الحساب',
  AppStrings.settingsMyAccount: 'حسابي',
  AppStrings.settingsChangePassword: 'تغيير كلمة المرور',
  AppStrings.settingsNotification: 'الإشعارات',
  AppStrings.settingsPreferences: 'التفضيلات',
  AppStrings.settingsTheme: 'المظهر',
  AppStrings.settingsLanguage: 'اللغة',
  AppStrings.settingsCurrentLanguage: 'العربية',
  AppStrings.settingsPayment: 'الدفع',
  AppStrings.settingsUpgradePremium: 'الترقية إلى بريميوم',
  AppStrings.settingsSupport: 'الدعم',
  AppStrings.settingsHelpCenter: 'مركز المساعدة',
  AppStrings.settingsTerms: 'الشروط والأحكام',
  AppStrings.settingsPrivacy: 'سياسة الخصوصية',
  AppStrings.settingsLogout: 'تسجيل الخروج',

  // Language names
  AppStrings.languageEnglish: 'الإنجليزية',
  AppStrings.languageBengali: 'البنغالية',
  AppStrings.languageArabic: 'العربية',
  AppStrings.languageSuggested: 'مقترحة',
  AppStrings.languageOthers: 'أخرى',
  AppStrings.languageSave: 'حفظ',

  // Errors
  AppStrings.errorUnknown: 'حدث خطأ غير متوقع.',
  AppStrings.errorNoInternet: 'لا يوجد اتصال بالإنترنت.',
  AppStrings.errorTimeout: 'انتهت مهلة الطلب. يرجى المحاولة مرة أخرى.',
  AppStrings.errorSessionExpired: 'انتهت الجلسة. يرجى تسجيل الدخول مرة أخرى.',
  AppStrings.errorBadRequest: 'طلب غير صالح.',
  AppStrings.errorUnauthorized: 'غير مصرح.',
  AppStrings.errorForbidden: 'تم رفض الوصول.',
  AppStrings.errorNotFound: 'المورد غير موجود.',
  AppStrings.errorValidation: 'فشل التحقق.',
  AppStrings.errorServer: 'خطأ في الخادم.',
  AppStrings.errorRequestFailed: 'فشل الطلب.',
  AppStrings.errorRetry: 'حاول مرة أخرى',

  // Screen states
  AppStrings.stateLoading: 'جارٍ التحميل...',
  AppStrings.stateEmptyTitle: 'لا يوجد شيء هنا بعد',
  AppStrings.stateEmptyMessage: 'عند توفر محتوى جديد، سيظهر هنا.',
  AppStrings.stateErrorTitle: 'حدث خطأ ما',
  AppStrings.stateOfflineTitle: 'أنت غير متصل',
  AppStrings.stateOfflineMessage: 'تحقق من اتصالك بالإنترنت وحاول مرة أخرى.',
  AppStrings.stateRefreshFailed: 'تعذّر التحديث. يتم عرض المحتوى السابق.',

  // Dev scenario switcher
  AppStrings.devScenarioBadge: 'DEV · @name',
  AppStrings.devScenarioLive: 'مباشر',
  AppStrings.devScenarioLoading: 'تحميل',
  AppStrings.devScenarioEmpty: 'فارغ',
  AppStrings.devScenarioError: 'خطأ',
  AppStrings.devScenarioOffline: 'غير متصل',

  // Form validation
  AppStrings.validationEmailRequired: 'البريد الإلكتروني مطلوب',
  AppStrings.validationEmailInvalid: 'أدخل بريدًا إلكترونيًا صالحًا',
  AppStrings.validationPasswordRequired: 'كلمة المرور مطلوبة',
  AppStrings.validationPasswordTooShort: 'يجب ألا تقل كلمة المرور عن 6 أحرف',
  AppStrings.validationFieldRequired: '@field مطلوب',
  AppStrings.validationFieldDefault: 'الحقل',
};
