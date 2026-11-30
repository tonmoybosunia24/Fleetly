import 'package:fleetly/core/utils/app_strings.dart';

/// English (United States) translations, keyed by [AppStrings].
const Map<String, String> enUS = {
  AppStrings.appName: 'Fleetly',
  AppStrings.splashTitle: 'Fleetly',
  AppStrings.splashTagline: 'Rent  •  Trips  •  Profit — all in one place',
  AppStrings.splashVersion: 'Version @version',

  // Onboarding
  AppStrings.onboardingNext: 'Next',
  AppStrings.onboardingTitle1: 'Track Your Earnings',
  AppStrings.onboardingDesc1: 'Easily record daily trips, maintenance expenses, and rental income. Get complete financial insights and keep your accounts up to date.',
  AppStrings.onboardingTitle2: 'Manage Expenses',
  AppStrings.onboardingDesc2: 'Log fuel costs, repair bills, and service routines. Set timely reminders to keep your vehicles in perfect condition.',
  AppStrings.onboardingTitle3: 'Get Detailed Insights',
  AppStrings.onboardingDesc3: 'Generate smart weekly or monthly reports with a single tap. Understand your cash flow and grow your vehicle business.',

  // Auth (shared by the auth screens)
  AppStrings.authSignIn: 'Sign In',
  AppStrings.authSignUp: 'Sign Up',
  AppStrings.authNoAccount: 'Don’t have an Account?',
  AppStrings.authOrContinueWith: 'Or Continue With',
  AppStrings.authContinueWithFacebook: 'Continue With Facebook',
  AppStrings.authContinueWithGoogle: 'Continue With Google',
  AppStrings.authEmailHint: 'Enter Your Email',
  AppStrings.authPasswordHint: 'Enter Your Password',
  AppStrings.authHaveAccount: 'Already have an account?',
  AppStrings.authSubmit: 'Submit',

  // Welcome
  AppStrings.welcomeTitle: 'Let’s Get Started',

  // Login
  AppStrings.loginTitle: 'Welcome Back!',
  AppStrings.loginRememberMe: 'Remember me',
  AppStrings.loginForgotPassword: 'Forgot Password?',

  // Register
  AppStrings.registerTitle: 'Create Account',
  AppStrings.registerName: 'Name',
  AppStrings.registerNameHint: 'Enter Your Name',
  AppStrings.registerConfirmPasswordHint: 'Enter Your Confirm Password',
  AppStrings.registerAgreeTerms: 'I agree to the Terms & Privacy Policy',
  AppStrings.registerTermsRequired: 'Please accept the Terms & Privacy Policy',

  // Forgot password
  AppStrings.forgotPasswordTitle: 'Forgot Password?',
  AppStrings.forgotPasswordSubtitle: 'Don’t worry! It happens. Please enter the email associated with your account.',
  AppStrings.forgotPasswordSendOtp: 'Send OTP',
  AppStrings.forgotPasswordRemember: 'Remember Password?',

  // OTP verification
  AppStrings.otpTitle: 'OTP Verification',
  AppStrings.otpSubtitle:
      'Please enter the @length-digit code sent to your email',
  AppStrings.otpCodeRequired: 'Enter the @length-digit code',
  AppStrings.otpNoCode: 'Didn’t receive the code?',
  AppStrings.otpResend: 'Resend',
  AppStrings.otpCountdown: '@times',

  // Change password
  AppStrings.changePasswordTitle: 'Create New Password',
  AppStrings.changePasswordSubtitle:
      'Your new password must be different from previously used passwords.',
  AppStrings.changePasswordNewHint: 'Enter Your New Password',
  AppStrings.changePasswordConfirmHint: 'Confirm Your New Password',

  // Home
  AppStrings.homeOverview: 'Overview',
  AppStrings.homeAllVehicles: 'All Vehicles',
  AppStrings.homeMonthExpenses: 'This Month’s Expenses',
  AppStrings.homeTrendMore: '@percent% more than last month',
  AppStrings.homeTrendLess: '@percent% less than last month',
  AppStrings.homeFullReport: 'Full Report ›',
  AppStrings.homeTrips: 'Trips',
  AppStrings.homeDistance: 'Distance',
  AppStrings.homeDistanceValue: '@value km',
  AppStrings.homeFuel: 'Fuel',
  AppStrings.homeFuelValue: '@value L',
  AppStrings.homeQuickActions: 'Quick Actions',
  AppStrings.homeStartTrip: 'Start Trip',
  AppStrings.homeAddExpense: 'Add Expense',
  AppStrings.homeAddVehicle: 'Add Vehicle',
  AppStrings.homeAddDriver: 'Add Driver',
  AppStrings.homeUpcomingReminders: 'Upcoming Reminders',
  AppStrings.homeRecentExpenses: 'Recent Expenses',
  AppStrings.homeSeeAll: 'See all',
  AppStrings.homeNoReminders: 'No reminders right now',
  AppStrings.homeNoExpenses: 'No expenses yet',

  // Vehicle documents
  AppStrings.documentFitnessCertificate: 'Fitness Certificate',
  AppStrings.documentInsurance: 'Insurance',
  AppStrings.documentTaxToken: 'Tax Token',
  AppStrings.documentValid: 'Valid',
  AppStrings.documentExpiresSoon: 'Expires Soon',
  AppStrings.documentExpired: 'Expired',

  // Reminders
  AppStrings.remindersTitle: 'Reminders',
  AppStrings.remindersFilterAll: 'All',
  AppStrings.remindersFilterOverdue: 'Overdue',
  AppStrings.remindersFilterDueSoon: 'Due Soon',
  AppStrings.remindersFilterUpcoming: 'Upcoming',
  AppStrings.remindersStatusActive: 'Active',
  AppStrings.remindersStatusExpiringSoon: 'Expiring Soon',
  AppStrings.remindersAdd: 'Add A Reminder',
  AppStrings.remindersEmptyTitle: 'No reminders yet',
  AppStrings.remindersEmptyMessage:
      'Add vehicle or driver renewal reminders to stay ahead of expiry dates.',
  AppStrings.remindersEmptyFilter: 'No reminders match this filter',
  AppStrings.remindersLoading: 'Loading reminders',
  AppStrings.reminderAit: 'AIT (Advance Income Tax)',
  AppStrings.reminderRoutePermit: 'Route Permit',
  AppStrings.reminderDrivingLicense: 'Driving License',
  AppStrings.reminderRegistrationRenewal: 'Registration Renewal',
  AppStrings.remindersAddSubtitle: 'Pick a vehicle and get reminded on time',
  AppStrings.reminderVehicleLabel: 'Vehicle',
  AppStrings.reminderVehicleHint: 'Select Vehicle',
  AppStrings.reminderDocumentTypeLabel: 'Document Type',
  AppStrings.reminderTypeFitnessShort: 'Fitness',
  AppStrings.reminderDocumentNameLabel: 'Document Name',
  AppStrings.reminderDocumentNameHint: 'Insurance Policy – Green Delta',
  AppStrings.reminderExpiryDateLabel: 'Expiry Date',
  AppStrings.reminderExpiryDateHint: 'DD/MM/YYYY',
  AppStrings.reminderRemindMe: 'Remind me',
  AppStrings.reminderDaysBefore: '7 days before expiry',
  AppStrings.reminderUploadTitle: 'Upload a photo or PDF',
  AppStrings.reminderUploadSubtitle: 'Optional · Max 5 MB',
  AppStrings.reminderSave: 'Save Reminder',
  AppStrings.reminderVehicleRequired: 'Please select a vehicle',
  AppStrings.reminderDateRequired: 'Please pick an expiry date',
  AppStrings.reminderSaved: 'Reminder added',

  // Expenses
  AppStrings.expenseFine: 'Fines',
  AppStrings.expenseWashing: 'Washing',
  AppStrings.expenseParking: 'Parking',
  AppStrings.expenseOthers: 'Others',
  AppStrings.paymentBank: 'Bank',
  AppStrings.paymentNagad: 'Nagad',
  AppStrings.paymentBkash: 'bKash',
  AppStrings.paymentCash: 'Cash',

  // Main screen tabs and header
  AppStrings.navHome: 'Home',
  AppStrings.navGarage: 'Garage',
  AppStrings.navRentals: 'Rentals',
  AppStrings.navReports: 'Reports',
  AppStrings.navSettings: 'Settings',
  AppStrings.navNotifications: 'Notifications',
  AppStrings.mainWelcome: 'Welcome',

  // Coming soon
  AppStrings.comingSoon: 'Coming soon',
  AppStrings.comingSoonMessage: "We're working on this. Check back soon.",

  // Profile
  AppStrings.settingsAccountSettings: 'Account Settings',
  AppStrings.settingsMyAccount: 'My Account',
  AppStrings.settingsChangePassword: 'Change Password',
  AppStrings.settingsNotification: 'Notification',
  AppStrings.settingsPreferences: 'Preferences',
  AppStrings.settingsTheme: 'Theme',
  AppStrings.settingsLanguage: 'Language',
  AppStrings.settingsCurrentLanguage: 'English (US)',
  AppStrings.settingsPayment: 'Payment',
  AppStrings.settingsUpgradePremium: 'Upgrade To Premium',
  AppStrings.settingsSupport: 'Support',
  AppStrings.settingsHelpCenter: 'Help Center',
  AppStrings.settingsTerms: 'Terms & Conditions',
  AppStrings.settingsPrivacy: 'Privacy Policy',
  AppStrings.settingsLogout: 'Logout',

  // Language names
  AppStrings.languageEnglish: 'English',
  AppStrings.languageBengali: 'Bangla',
  AppStrings.languageArabic: 'Arabic',
  AppStrings.languageSuggested: 'Suggested',
  AppStrings.languageOthers: 'Others',
  AppStrings.languageSave: 'Save',

  // Errors
  AppStrings.errorUnknown: 'An unexpected error occurred.',
  AppStrings.errorNoInternet: 'No internet connection.',
  AppStrings.errorTimeout: 'Request timed out. Please try again.',
  AppStrings.errorSessionExpired: 'Session expired. Please log in again.',
  AppStrings.errorBadRequest: 'Invalid request.',
  AppStrings.errorUnauthorized: 'Unauthorized.',
  AppStrings.errorForbidden: 'Access denied.',
  AppStrings.errorNotFound: 'Resource not found.',
  AppStrings.errorValidation: 'Validation failed.',
  AppStrings.errorServer: 'Server error.',
  AppStrings.errorRequestFailed: 'Request failed.',
  AppStrings.errorRetry: 'Try again',

  // Screen states
  AppStrings.stateLoading: 'Loading...',
  AppStrings.stateEmptyTitle: 'Nothing here yet',
  AppStrings.stateEmptyMessage:
      'When new content is available, it will show up here.',
  AppStrings.stateErrorTitle: 'Something went wrong',
  AppStrings.stateOfflineTitle: 'You\'re offline',
  AppStrings.stateOfflineMessage:
      'Check your internet connection and try again.',
  AppStrings.stateRefreshFailed: 'Couldn\'t refresh. Showing previous content.',

  // Dev scenario switcher
  AppStrings.devScenarioBadge: 'DEV · @name',
  AppStrings.devScenarioLive: 'Live',
  AppStrings.devScenarioLoading: 'Loading',
  AppStrings.devScenarioEmpty: 'Empty',
  AppStrings.devScenarioError: 'Error',
  AppStrings.devScenarioOffline: 'Offline',

  // Form validation
  AppStrings.validationEmailRequired: 'Email is required',
  AppStrings.validationEmailInvalid: 'Enter a valid email',
  AppStrings.validationPasswordRequired: 'Password is required',
  AppStrings.validationPasswordTooShort:
      'Password must be at least 6 characters',
  AppStrings.validationFieldRequired: '@field is required',
  AppStrings.validationFieldDefault: 'Field',
  AppStrings.validationConfirmPasswordRequired: 'Please confirm your password',
  AppStrings.validationPasswordMismatch: 'Passwords do not match',
};
