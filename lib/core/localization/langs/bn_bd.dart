import 'package:fleetly/core/utils/app_strings.dart';

/// Bengali (Bangladesh) translations, keyed by [AppStrings].
const Map<String, String> bnBD = {
  AppStrings.appName: 'Fleetly',
  AppStrings.splashTitle: 'Fleetly',
  AppStrings.splashTagline: 'ভাড়া  •  ট্রিপ  •  লাভ — সব এক জায়গায়',
  AppStrings.splashVersion: 'ভার্সন @version',

  // Onboarding
  AppStrings.onboardingSkip: 'এড়িয়ে যান',
  AppStrings.onboardingNext: 'পরবর্তী',
  AppStrings.onboardingGetStarted: 'শুরু করুন',
  AppStrings.onboardingTitle1: 'স্বাগতম',
  AppStrings.onboardingDesc1: 'শুরু করার জন্য যা কিছু দরকার, সব এক জায়গায়।',
  AppStrings.onboardingTitle2: 'আপডেট থাকুন',
  AppStrings.onboardingDesc2:
      'সময়মতো নোটিফিকেশন পান, যাতে গুরুত্বপূর্ণ কিছু মিস না হয়।',
  AppStrings.onboardingTitle3: 'নিজের মতো সাজান',
  AppStrings.onboardingDesc3: 'আপনার কাজের ধরন অনুযায়ী সেটিংস সাজিয়ে নিন।',

  // Login
  AppStrings.loginTitle: 'আবার স্বাগতম!',
  AppStrings.loginEmailHint: 'আপনার ইমেইল লিখুন',
  AppStrings.loginPasswordHint: 'আপনার পাসওয়ার্ড লিখুন',
  AppStrings.loginRememberMe: 'মনে রাখুন',
  AppStrings.loginSignIn: 'সাইন ইন',
  AppStrings.loginForgotPassword: 'পাসওয়ার্ড ভুলে গেছেন?',
  AppStrings.loginOrContinueWith: 'অথবা এভাবে চালিয়ে যান',
  AppStrings.loginNoAccount: 'অ্যাকাউন্ট নেই?',
  AppStrings.loginSignUp: 'সাইন আপ',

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
};
