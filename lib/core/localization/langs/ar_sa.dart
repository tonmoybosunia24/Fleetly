import 'package:fleetly/core/utils/app_strings.dart';

/// Arabic (Saudi Arabia) translations, keyed by [AppStrings].
const Map<String, String> arSA = {
  AppStrings.appName: 'Fleetly',
  AppStrings.splashTitle: 'Fleetly',
  AppStrings.splashTagline: 'إيجار  •  رحلات  •  أرباح — كل شيء في مكان واحد',
  AppStrings.splashVersion: 'الإصدار @version',

  // Onboarding
  AppStrings.onboardingNext: 'التالي',
  AppStrings.onboardingTitle1: 'تتبّع أرباحك',
  AppStrings.onboardingDesc1: 'سجّل الرحلات اليومية ومصاريف الصيانة ودخل الإيجار بسهولة. احصل على صورة مالية كاملة وحافظ على حساباتك محدّثة.',
  AppStrings.onboardingTitle2: 'أدِر مصاريفك',
  AppStrings.onboardingDesc2: 'سجّل تكاليف الوقود وفواتير الإصلاح ومواعيد الصيانة. اضبط تذكيرات في وقتها لتبقى مركباتك في أفضل حال.',
  AppStrings.onboardingTitle3: 'احصل على تقارير مفصّلة',
  AppStrings.onboardingDesc3: 'أنشئ تقارير أسبوعية أو شهرية بلمسة واحدة. افهم تدفّقك النقدي ونمِّ أعمال مركباتك.',

  // Auth (shared by the auth screens)
  AppStrings.authSignIn: 'تسجيل الدخول',
  AppStrings.authSignUp: 'إنشاء حساب',
  AppStrings.authNoAccount: 'ليس لديك حساب؟',
  AppStrings.authOrContinueWith: 'أو المتابعة باستخدام',
  AppStrings.authContinueWithFacebook: 'المتابعة باستخدام فيسبوك',
  AppStrings.authContinueWithGoogle: 'المتابعة باستخدام جوجل',
  AppStrings.authEmailHint: 'أدخل بريدك الإلكتروني',
  AppStrings.authPasswordHint: 'أدخل كلمة المرور',
  AppStrings.authHaveAccount: 'لديك حساب بالفعل؟',
  AppStrings.authSubmit: 'إرسال',

  // Welcome
  AppStrings.welcomeTitle: 'لنبدأ',

  // Login
  AppStrings.loginTitle: 'مرحباً بعودتك!',
  AppStrings.loginRememberMe: 'تذكرني',
  AppStrings.loginForgotPassword: 'نسيت كلمة المرور؟',

  // Register
  AppStrings.registerTitle: 'إنشاء حساب',
  AppStrings.registerName: 'الاسم',
  AppStrings.registerNameHint: 'أدخل اسمك',
  AppStrings.registerConfirmPasswordHint: 'أعد إدخال كلمة المرور',
  AppStrings.registerAgreeTerms: 'أوافق على الشروط وسياسة الخصوصية',
  AppStrings.registerTermsRequired: 'يرجى الموافقة على الشروط وسياسة الخصوصية',

  // Forgot password
  AppStrings.forgotPasswordTitle: 'نسيت كلمة المرور؟',
  AppStrings.forgotPasswordSubtitle:
      'لا تقلق! يحدث ذلك. يرجى إدخال البريد الإلكتروني المرتبط بحسابك.',
  AppStrings.forgotPasswordSendOtp: 'إرسال الرمز',
  AppStrings.forgotPasswordRemember: 'تذكرت كلمة المرور؟',

  // OTP verification
  AppStrings.otpTitle: 'التحقق من الرمز',
  AppStrings.otpSubtitle:
      'يرجى إدخال الرمز المكوّن من @length أرقام المرسل إلى بريدك الإلكتروني',
  AppStrings.otpCodeRequired: 'أدخل الرمز المكوّن من @length أرقام',
  AppStrings.otpNoCode: 'لم يصلك الرمز؟',
  AppStrings.otpResend: 'إعادة الإرسال',
  AppStrings.otpCountdown: '@time ث',

  // Change password
  AppStrings.changePasswordTitle: 'إنشاء كلمة مرور جديدة',
  AppStrings.changePasswordSubtitle:
      'يجب أن تختلف كلمة المرور الجديدة عن كلمات المرور المستخدمة سابقًا.',
  AppStrings.changePasswordNewHint: 'أدخل كلمة المرور الجديدة',
  AppStrings.changePasswordConfirmHint: 'أكّد كلمة المرور الجديدة',

  // Home
  AppStrings.homeOverview: 'نظرة عامة',
  AppStrings.homeAllVehicles: 'كل المركبات',
  AppStrings.homeMonthExpenses: 'مصاريف هذا الشهر',
  AppStrings.homeTrendMore: 'أكثر بنسبة @percent% من الشهر الماضي',
  AppStrings.homeTrendLess: 'أقل بنسبة @percent% من الشهر الماضي',
  AppStrings.homeFullReport: 'التقرير الكامل ‹',
  AppStrings.homeTrips: 'الرحلات',
  AppStrings.homeDistance: 'المسافة',
  AppStrings.homeDistanceValue: '@value كم',
  AppStrings.homeFuel: 'الوقود',
  AppStrings.homeFuelValue: '@value لتر',
  AppStrings.homeQuickActions: 'إجراءات سريعة',
  AppStrings.homeStartTrip: 'بدء رحلة',
  AppStrings.homeAddExpense: 'إضافة مصروف',
  AppStrings.homeAddVehicle: 'إضافة مركبة',
  AppStrings.homeAddDriver: 'إضافة سائق',
  AppStrings.homeUpcomingReminders: 'التذكيرات القادمة',
  AppStrings.homeRecentExpenses: 'المصاريف الأخيرة',
  AppStrings.homeSeeAll: 'عرض الكل',
  AppStrings.homeNoReminders: 'لا توجد تذكيرات حاليًا',
  AppStrings.homeNoExpenses: 'لا توجد مصاريف بعد',

  // Vehicle documents
  AppStrings.documentFitnessCertificate: 'شهادة الصلاحية',
  AppStrings.documentInsurance: 'التأمين',
  AppStrings.documentTaxToken: 'رسوم الضريبة',
  AppStrings.documentValid: 'ساري',
  AppStrings.documentExpiresSoon: 'ينتهي قريبًا',
  AppStrings.documentExpired: 'منتهي',

  // Reminders
  AppStrings.remindersTitle: 'التذكيرات',
  AppStrings.remindersFilterAll: 'الكل',
  AppStrings.remindersFilterOverdue: 'متأخرة',
  AppStrings.remindersFilterDueSoon: 'تستحق قريبًا',
  AppStrings.remindersFilterUpcoming: 'القادمة',
  AppStrings.remindersStatusActive: 'نشط',
  AppStrings.remindersStatusExpiringSoon: 'ينتهي قريبًا',
  AppStrings.remindersAdd: 'إضافة تذكير',
  AppStrings.remindersEmptyTitle: 'لا توجد تذكيرات بعد',
  AppStrings.remindersEmptyMessage:
      'أضف تذكيرات تجديد للمركبات أو السائقين لمتابعة تواريخ الانتهاء.',
  AppStrings.remindersEmptyFilter: 'لا توجد تذكيرات تطابق هذا الفلتر',
  AppStrings.remindersLoading: 'جارٍ تحميل التذكيرات',
  AppStrings.reminderAit: 'ضريبة الدخل المقدمة (AIT)',
  AppStrings.reminderRoutePermit: 'تصريح المسار',
  AppStrings.reminderDrivingLicense: 'رخصة القيادة',
  AppStrings.reminderRegistrationRenewal: 'تجديد التسجيل',
  AppStrings.remindersAddSubtitle:
      'اختر مركبة واحصل على تذكير في الوقت المناسب',
  AppStrings.reminderVehicleLabel: 'المركبة',
  AppStrings.reminderVehicleHint: 'اختر المركبة',
  AppStrings.reminderDocumentTypeLabel: 'نوع المستند',
  AppStrings.reminderTypeFitnessShort: 'الصلاحية',
  AppStrings.reminderDocumentNameLabel: 'اسم المستند',
  AppStrings.reminderDocumentNameHint: 'وثيقة التأمين – غرين ديلتا',
  AppStrings.reminderExpiryDateLabel: 'تاريخ الانتهاء',
  AppStrings.reminderExpiryDateHint: 'DD/MM/YYYY',
  AppStrings.reminderRemindMe: 'ذكّرني',
  AppStrings.reminderDaysBefore: 'قبل الانتهاء بـ 7 أيام',
  AppStrings.reminderUploadTitle: 'رفع صورة أو ملف PDF',
  AppStrings.reminderUploadSubtitle: 'اختياري · بحد أقصى 5 ميجابايت',
  AppStrings.reminderSave: 'حفظ التذكير',
  AppStrings.reminderVehicleRequired: 'يرجى اختيار مركبة',
  AppStrings.reminderDateRequired: 'يرجى اختيار تاريخ الانتهاء',
  AppStrings.reminderSaved: 'تمت إضافة التذكير',

  // Expenses
  AppStrings.expenseFine: 'مخالفات',
  AppStrings.expenseWashing: 'غسيل',
  AppStrings.expenseParking: 'مواقف',
  AppStrings.expenseOthers: 'أخرى',
  AppStrings.paymentBank: 'بنك',
  AppStrings.paymentNagad: 'ناجاد',
  AppStrings.paymentBkash: 'بيكاش',
  AppStrings.paymentCash: 'نقدًا',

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
  AppStrings.validationConfirmPasswordRequired: 'يرجى تأكيد كلمة المرور',
  AppStrings.validationPasswordMismatch: 'كلمتا المرور غير متطابقتين',
};
