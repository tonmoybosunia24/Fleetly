import 'package:fleetly/core/utils/app_strings.dart';

/// Bengali (Bangladesh) translations, keyed by [AppStrings].
const Map<String, String> bnBD = {
  AppStrings.appName: 'Fleetly',
  AppStrings.splashTitle: 'Fleetly',
  AppStrings.splashTagline: 'ভাড়া  •  ট্রিপ  •  লাভ — সব এক জায়গায়',
  AppStrings.splashVersion: 'ভার্সন @version',

  // Onboarding
  AppStrings.onboardingNext: 'পরবর্তী',
  AppStrings.onboardingTitle1: 'আয়ের হিসাব রাখুন',
  AppStrings.onboardingDesc1: 'প্রতিদিনের ট্রিপ, রক্ষণাবেক্ষণের খরচ আর ভাড়ার আয় সহজে লিখে রাখুন। পুরো আর্থিক হিসাব দেখুন আর খাতা সবসময় হালনাগাদ রাখুন।',
  AppStrings.onboardingTitle2: 'খরচ সামলান',
  AppStrings.onboardingDesc2: 'জ্বালানি, মেরামতের বিল আর সার্ভিসের রুটিন লিখে রাখুন। সময়মতো রিমাইন্ডার দিয়ে গাড়িগুলো সবসময় ভালো অবস্থায় রাখুন।',
  AppStrings.onboardingTitle3: 'বিস্তারিত রিপোর্ট পান',
  AppStrings.onboardingDesc3: 'এক ট্যাপে সাপ্তাহিক বা মাসিক রিপোর্ট তৈরি করুন। টাকার আসা-যাওয়া বুঝুন আর গাড়ির ব্যবসা বাড়ান।',

  // Auth (shared by the auth screens)
  AppStrings.authSignIn: 'সাইন ইন',
  AppStrings.authSignUp: 'সাইন আপ',
  AppStrings.authNoAccount: 'অ্যাকাউন্ট নেই?',
  AppStrings.authOrContinueWith: 'অথবা এভাবে চালিয়ে যান',
  AppStrings.authContinueWithFacebook: 'Facebook দিয়ে চালিয়ে যান',
  AppStrings.authContinueWithGoogle: 'Google দিয়ে চালিয়ে যান',
  AppStrings.authEmailHint: 'আপনার ইমেইল লিখুন',
  AppStrings.authPasswordHint: 'আপনার পাসওয়ার্ড লিখুন',
  AppStrings.authHaveAccount: 'আগে থেকেই অ্যাকাউন্ট আছে?',
  AppStrings.authSubmit: 'জমা দিন',

  // Welcome
  AppStrings.welcomeTitle: 'চলুন শুরু করি',

  // Login
  AppStrings.loginTitle: 'আবার স্বাগতম!',
  AppStrings.loginRememberMe: 'মনে রাখুন',
  AppStrings.loginForgotPassword: 'পাসওয়ার্ড ভুলে গেছেন?',

  // Register
  AppStrings.registerTitle: 'অ্যাকাউন্ট তৈরি করুন',
  AppStrings.registerName: 'নাম',
  AppStrings.registerNameHint: 'আপনার নাম লিখুন',
  AppStrings.registerConfirmPasswordHint: 'পাসওয়ার্ডটি আবার লিখুন',
  AppStrings.registerAgreeTerms: 'আমি শর্তাবলি ও গোপনীয়তা নীতিতে সম্মত',
  AppStrings.registerTermsRequired: 'শর্তাবলি ও গোপনীয়তা নীতিতে সম্মতি দিন',

  // Forgot password
  AppStrings.forgotPasswordTitle: 'পাসওয়ার্ড ভুলে গেছেন?',
  AppStrings.forgotPasswordSubtitle:
      'চিন্তা করবেন না! এমন হতেই পারে। আপনার অ্যাকাউন্টের ইমেইলটি লিখুন।',
  AppStrings.forgotPasswordSendOtp: 'OTP পাঠান',
  AppStrings.forgotPasswordRemember: 'পাসওয়ার্ড মনে পড়েছে?',

  // OTP verification
  AppStrings.otpTitle: 'OTP যাচাই',
  AppStrings.otpSubtitle: 'আপনার ইমেইলে পাঠানো @length সংখ্যার কোডটি লিখুন',
  AppStrings.otpCodeRequired: '@length সংখ্যার কোডটি লিখুন',
  AppStrings.otpNoCode: 'কোড পাননি?',
  AppStrings.otpResend: 'আবার পাঠান',
  AppStrings.otpCountdown: '@time সে.',

  // Change password
  AppStrings.changePasswordTitle: 'নতুন পাসওয়ার্ড তৈরি করুন',
  AppStrings.changePasswordSubtitle:
      'নতুন পাসওয়ার্ডটি আগের পাসওয়ার্ডগুলো থেকে আলাদা হতে হবে।',
  AppStrings.changePasswordNewHint: 'নতুন পাসওয়ার্ড লিখুন',
  AppStrings.changePasswordConfirmHint: 'নতুন পাসওয়ার্ডটি আবার লিখুন',

  // Home
  AppStrings.homeOverview: 'সারসংক্ষেপ',
  AppStrings.homeAllVehicles: 'সব গাড়ি',
  AppStrings.homeMonthExpenses: 'এই মাসের খরচ',
  AppStrings.homeTrendMore: 'গত মাসের চেয়ে @percent% বেশি',
  AppStrings.homeTrendLess: 'গত মাসের চেয়ে @percent% কম',
  AppStrings.homeFullReport: 'পুরো রিপোর্ট ›',
  AppStrings.homeTrips: 'ট্রিপ',
  AppStrings.homeDistance: 'দূরত্ব',
  AppStrings.homeDistanceValue: '@value কিমি',
  AppStrings.homeFuel: 'জ্বালানি',
  AppStrings.homeFuelValue: '@value লি.',
  AppStrings.homeQuickActions: 'দ্রুত কাজ',
  AppStrings.homeStartTrip: 'ট্রিপ শুরু',
  AppStrings.homeAddExpense: 'খরচ যোগ',
  AppStrings.homeAddVehicle: 'গাড়ি যোগ',
  AppStrings.homeAddDriver: 'ড্রাইভার যোগ',
  AppStrings.homeUpcomingReminders: 'আসন্ন রিমাইন্ডার',
  AppStrings.homeRecentExpenses: 'সাম্প্রতিক খরচ',
  AppStrings.homeSeeAll: 'সব দেখুন',
  AppStrings.homeNoReminders: 'এখন কোনো রিমাইন্ডার নেই',
  AppStrings.homeNoExpenses: 'এখনো কোনো খরচ নেই',

  // Vehicle documents
  AppStrings.documentFitnessCertificate: 'ফিটনেস সার্টিফিকেট',
  AppStrings.documentInsurance: 'ইন্স্যুরেন্স',
  AppStrings.documentTaxToken: 'ট্যাক্স টোকেন',
  AppStrings.documentValid: 'বৈধ',
  AppStrings.documentExpiresSoon: 'শীঘ্রই শেষ',
  AppStrings.documentExpired: 'মেয়াদ শেষ',

  // Reminders
  AppStrings.remindersTitle: 'রিমাইন্ডার',
  AppStrings.remindersFilterAll: 'সব',
  AppStrings.remindersFilterOverdue: 'মেয়াদোত্তীর্ণ',
  AppStrings.remindersFilterDueSoon: 'শীঘ্রই শেষ',
  AppStrings.remindersFilterUpcoming: 'আসন্ন',
  AppStrings.remindersStatusActive: 'সক্রিয়',
  AppStrings.remindersStatusExpiringSoon: 'শীঘ্রই শেষ',
  AppStrings.remindersAdd: 'রিমাইন্ডার যোগ করুন',
  AppStrings.remindersEmptyTitle: 'এখনো কোনো রিমাইন্ডার নেই',
  AppStrings.remindersEmptyMessage:
      'মেয়াদ শেষ হওয়ার আগেই সতর্ক থাকতে গাড়ি বা ড্রাইভারের রিমাইন্ডার যোগ করুন।',
  AppStrings.remindersEmptyFilter: 'এই ফিল্টারে কোনো রিমাইন্ডার নেই',
  AppStrings.remindersLoading: 'রিমাইন্ডার লোড হচ্ছে',
  AppStrings.reminderAit: 'এআইটি (অগ্রিম আয়কর)',
  AppStrings.reminderRoutePermit: 'রুট পারমিট',
  AppStrings.reminderDrivingLicense: 'ড্রাইভিং লাইসেন্স',
  AppStrings.reminderRegistrationRenewal: 'রেজিস্ট্রেশন নবায়ন',
  AppStrings.remindersAddSubtitle:
      'একটি গাড়ি বেছে নিন এবং সময়মতো রিমাইন্ডার পান',
  AppStrings.reminderVehicleLabel: 'গাড়ি',
  AppStrings.reminderVehicleHint: 'গাড়ি নির্বাচন করুন',
  AppStrings.reminderDocumentTypeLabel: 'ডকুমেন্টের ধরন',
  AppStrings.reminderTypeFitnessShort: 'ফিটনেস',
  AppStrings.reminderDocumentNameLabel: 'ডকুমেন্টের নাম',
  AppStrings.reminderDocumentNameHint: 'ইন্স্যুরেন্স পলিসি – গ্রীন ডেল্টা',
  AppStrings.reminderExpiryDateLabel: 'মেয়াদ শেষের তারিখ',
  AppStrings.reminderExpiryDateHint: 'DD/MM/YYYY',
  AppStrings.reminderRemindMe: 'আমাকে মনে করিয়ে দিন',
  AppStrings.reminderDaysBefore: 'মেয়াদ শেষের ৭ দিন আগে',
  AppStrings.reminderUploadTitle: 'ছবি বা পিডিএফ আপলোড করুন',
  AppStrings.reminderUploadSubtitle: 'ঐচ্ছিক · সর্বোচ্চ ৫ এমবি',
  AppStrings.reminderSave: 'রিমাইন্ডার সেভ করুন',
  AppStrings.reminderVehicleRequired: 'দয়া করে একটি গাড়ি নির্বাচন করুন',
  AppStrings.reminderDateRequired: 'দয়া করে মেয়াদ শেষের তারিখ বেছে নিন',
  AppStrings.reminderSaved: 'রিমাইন্ডার যোগ করা হয়েছে',

  // Expenses
  AppStrings.expenseFine: 'জরিমানা',
  AppStrings.expenseWashing: 'ধোয়া',
  AppStrings.expenseParking: 'পার্কিং',
  AppStrings.expenseOthers: 'অন্যান্য',
  AppStrings.paymentBank: 'ব্যাংক',
  AppStrings.paymentNagad: 'নগদ',
  AppStrings.paymentBkash: 'বিকাশ',
  AppStrings.paymentCash: 'ক্যাশ',

  // Main screen tabs and header
  AppStrings.navHome: 'হোম',
  AppStrings.navGarage: 'গ্যারেজ',
  AppStrings.navRentals: 'ভাড়া',
  AppStrings.navReports: 'রিপোর্ট',
  AppStrings.navSettings: 'সেটিংস',
  AppStrings.navNotifications: 'নোটিফিকেশন',
  AppStrings.mainWelcome: 'স্বাগতম',

  // Coming soon
  AppStrings.comingSoon: 'শীঘ্রই আসছে',
  AppStrings.comingSoonMessage: 'আমরা এটি নিয়ে কাজ করছি। শীঘ্রই আবার দেখুন।',

  // Profile
  AppStrings.settingsAccountSettings: 'অ্যাকাউন্ট সেটিংস',
  AppStrings.settingsMyAccount: 'আমার অ্যাকাউন্ট',
  AppStrings.settingsChangePassword: 'পাসওয়ার্ড পরিবর্তন',
  AppStrings.settingsNotification: 'নোটিফিকেশন',
  AppStrings.settingsPreferences: 'পছন্দসমূহ',
  AppStrings.settingsTheme: 'থিম',
  AppStrings.settingsLanguage: 'ভাষা',
  AppStrings.settingsCurrentLanguage: 'বাংলা',
  AppStrings.settingsPayment: 'পেমেন্ট',
  AppStrings.settingsUpgradePremium: 'প্রিমিয়ামে আপগ্রেড করুন',
  AppStrings.settingsSupport: 'সহায়তা',
  AppStrings.settingsHelpCenter: 'সহায়তা কেন্দ্র',
  AppStrings.settingsTerms: 'শর্তাবলী',
  AppStrings.settingsPrivacy: 'প্রাইভেসি পলিসি',
  AppStrings.settingsLogout: 'লগ আউট',

  // Language names
  AppStrings.languageEnglish: 'ইংরেজি',
  AppStrings.languageBengali: 'বাংলা',
  AppStrings.languageArabic: 'আরবি',
  AppStrings.languageSuggested: 'প্রস্তাবিত',
  AppStrings.languageOthers: 'অন্যান্য',
  AppStrings.languageSave: 'সংরক্ষণ',

  // Errors
  AppStrings.errorUnknown: 'একটি অপ্রত্যাশিত সমস্যা হয়েছে।',
  AppStrings.errorNoInternet: 'ইন্টারনেট সংযোগ নেই।',
  AppStrings.errorTimeout: 'অনুরোধের সময় শেষ হয়ে গেছে। আবার চেষ্টা করুন।',
  AppStrings.errorSessionExpired: 'সেশনের মেয়াদ শেষ। আবার লগ ইন করুন।',
  AppStrings.errorBadRequest: 'অনুরোধটি সঠিক নয়।',
  AppStrings.errorUnauthorized: 'অনুমতি নেই।',
  AppStrings.errorForbidden: 'প্রবেশাধিকার নেই।',
  AppStrings.errorNotFound: 'কিছু খুঁজে পাওয়া যায়নি।',
  AppStrings.errorValidation: 'যাচাই ব্যর্থ হয়েছে।',
  AppStrings.errorServer: 'সার্ভারে সমস্যা হয়েছে।',
  AppStrings.errorRequestFailed: 'অনুরোধ ব্যর্থ হয়েছে।',
  AppStrings.errorRetry: 'আবার চেষ্টা করুন',

  // Screen states
  AppStrings.stateLoading: 'লোড হচ্ছে...',
  AppStrings.stateEmptyTitle: 'এখনো কিছু নেই',
  AppStrings.stateEmptyMessage: 'নতুন কিছু যোগ হলে এখানে দেখা যাবে।',
  AppStrings.stateErrorTitle: 'কিছু একটা সমস্যা হয়েছে',
  AppStrings.stateOfflineTitle: 'আপনি অফলাইনে আছেন',
  AppStrings.stateOfflineMessage: 'ইন্টারনেট সংযোগ দেখে আবার চেষ্টা করুন।',
  AppStrings.stateRefreshFailed: 'রিফ্রেশ করা যায়নি। আগের তথ্য দেখানো হচ্ছে।',

  // Dev scenario switcher
  AppStrings.devScenarioBadge: 'DEV · @name',
  AppStrings.devScenarioLive: 'লাইভ',
  AppStrings.devScenarioLoading: 'লোডিং',
  AppStrings.devScenarioEmpty: 'খালি',
  AppStrings.devScenarioError: 'এরর',
  AppStrings.devScenarioOffline: 'অফলাইন',

  // Form validation
  AppStrings.validationEmailRequired: 'ইমেইল দিতে হবে',
  AppStrings.validationEmailInvalid: 'সঠিক ইমেইল লিখুন',
  AppStrings.validationPasswordRequired: 'পাসওয়ার্ড দিতে হবে',
  AppStrings.validationPasswordTooShort: 'পাসওয়ার্ড কমপক্ষে ৬ অক্ষরের হতে হবে',
  AppStrings.validationFieldRequired: '@field পূরণ করতে হবে',
  AppStrings.validationFieldDefault: 'ঘরটি',
  AppStrings.validationConfirmPasswordRequired: 'পাসওয়ার্ডটি আবার লিখুন',
  AppStrings.validationPasswordMismatch: 'পাসওয়ার্ড মিলছে না',
};
