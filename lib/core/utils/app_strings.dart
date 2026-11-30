/// The translation keys of every UI text. Use them with `.tr`, e.g. `AppStrings.appName.tr`.
class AppStrings {
  // Private constructor to prevent instantiation
  AppStrings._();

  // General
  static const String appName = 'app_name';

  // Splash
  static const String splashTitle = 'splash_title';
  static const String splashTagline = 'splash_tagline';
  static const String splashVersion = 'splash_version';

  // Onboarding
  static const String onboardingNext = 'onboarding_next';
  static const String onboardingTitle1 = 'onboarding_title_1';
  static const String onboardingDesc1 = 'onboarding_desc_1';
  static const String onboardingTitle2 = 'onboarding_title_2';
  static const String onboardingDesc2 = 'onboarding_desc_2';
  static const String onboardingTitle3 = 'onboarding_title_3';
  static const String onboardingDesc3 = 'onboarding_desc_3';

  // Auth (shared by the auth screens)
  static const String authSignIn = 'auth_sign_in';
  static const String authSignUp = 'auth_sign_up';
  static const String authNoAccount = 'auth_no_account';
  static const String authOrContinueWith = 'auth_or_continue_with';
  static const String authContinueWithFacebook = 'auth_continue_with_facebook';
  static const String authContinueWithGoogle = 'auth_continue_with_google';
  static const String authEmailHint = 'auth_email_hint';
  static const String authPasswordHint = 'auth_password_hint';
  static const String authHaveAccount = 'auth_have_account';
  static const String authSubmit = 'auth_submit';

  // Welcome
  static const String welcomeTitle = 'welcome_title';

  // Login
  static const String loginTitle = 'login_title';
  static const String loginRememberMe = 'login_remember_me';
  static const String loginForgotPassword = 'login_forgot_password';

  // Register
  static const String registerTitle = 'register_title';
  static const String registerName = 'register_name';
  static const String registerNameHint = 'register_name_hint';
  static const String registerConfirmPasswordHint =
      'register_confirm_password_hint';
  static const String registerAgreeTerms = 'register_agree_terms';
  static const String registerTermsRequired = 'register_terms_required';

  // Forgot password
  static const String forgotPasswordTitle = 'forgot_password_title';
  static const String forgotPasswordSubtitle = 'forgot_password_subtitle';
  static const String forgotPasswordSendOtp = 'forgot_password_send_otp';
  static const String forgotPasswordRemember = 'forgot_password_remember';

  // OTP verification
  static const String otpTitle = 'otp_title';
  static const String otpSubtitle = 'otp_subtitle';
  static const String otpCodeRequired = 'otp_code_required';
  static const String otpNoCode = 'otp_no_code';
  static const String otpResend = 'otp_resend';
  static const String otpCountdown = 'otp_countdown';

  // Change password
  static const String changePasswordTitle = 'change_password_title';
  static const String changePasswordSubtitle = 'change_password_subtitle';
  static const String changePasswordNewHint = 'change_password_new_hint';
  static const String changePasswordConfirmHint =
      'change_password_confirm_hint';

  // Home
  static const String homeOverview = 'home_overview';
  static const String homeAllVehicles = 'home_all_vehicles';
  static const String homeMonthExpenses = 'home_month_expenses';
  static const String homeTrendMore = 'home_trend_more';
  static const String homeTrendLess = 'home_trend_less';
  static const String homeFullReport = 'home_full_report';
  static const String homeTrips = 'home_trips';
  static const String homeDistance = 'home_distance';
  static const String homeDistanceValue = 'home_distance_value';
  static const String homeFuel = 'home_fuel';
  static const String homeFuelValue = 'home_fuel_value';
  static const String homeQuickActions = 'home_quick_actions';
  static const String homeStartTrip = 'home_start_trip';
  static const String homeAddExpense = 'home_add_expense';
  static const String homeAddVehicle = 'home_add_vehicle';
  static const String homeAddDriver = 'home_add_driver';
  static const String homeUpcomingReminders = 'home_upcoming_reminders';
  static const String homeRecentExpenses = 'home_recent_expenses';
  static const String homeSeeAll = 'home_see_all';
  static const String homeNoReminders = 'home_no_reminders';
  static const String homeNoExpenses = 'home_no_expenses';

  // Vehicle documents
  static const String documentFitnessCertificate =
      'document_fitness_certificate';
  static const String documentInsurance = 'document_insurance';
  static const String documentTaxToken = 'document_tax_token';
  static const String documentValid = 'document_valid';
  static const String documentExpiresSoon = 'document_expires_soon';
  static const String documentExpired = 'document_expired';

  // Reminders
  static const String remindersTitle = 'reminders_title';
  static const String remindersFilterAll = 'reminders_filter_all';
  static const String remindersFilterOverdue = 'reminders_filter_overdue';
  static const String remindersFilterDueSoon = 'reminders_filter_due_soon';
  static const String remindersFilterUpcoming = 'reminders_filter_upcoming';
  static const String remindersStatusActive = 'reminders_status_active';
  static const String remindersStatusExpiringSoon =
      'reminders_status_expiring_soon';
  static const String remindersAdd = 'reminders_add';
  static const String remindersEmptyTitle = 'reminders_empty_title';
  static const String remindersEmptyMessage = 'reminders_empty_message';
  static const String remindersEmptyFilter = 'reminders_empty_filter';
  static const String remindersLoading = 'reminders_loading';
  static const String reminderAit = 'reminder_ait';
  static const String reminderRoutePermit = 'reminder_route_permit';
  static const String reminderDrivingLicense = 'reminder_driving_license';
  static const String reminderRegistrationRenewal =
      'reminder_registration_renewal';
  static const String remindersAddSubtitle = 'reminders_add_subtitle';
  static const String reminderVehicleLabel = 'reminder_vehicle_label';
  static const String reminderVehicleHint = 'reminder_vehicle_hint';
  static const String reminderDocumentTypeLabel =
      'reminder_document_type_label';
  static const String reminderTypeFitnessShort = 'reminder_type_fitness_short';
  static const String reminderDocumentNameLabel =
      'reminder_document_name_label';
  static const String reminderDocumentNameHint = 'reminder_document_name_hint';
  static const String reminderExpiryDateLabel = 'reminder_expiry_date_label';
  static const String reminderExpiryDateHint = 'reminder_expiry_date_hint';
  static const String reminderRemindMe = 'reminder_remind_me';
  static const String reminderDaysBefore = 'reminder_days_before';
  static const String reminderUploadTitle = 'reminder_upload_title';
  static const String reminderUploadSubtitle = 'reminder_upload_subtitle';
  static const String reminderSave = 'reminder_save';
  static const String reminderVehicleRequired = 'reminder_vehicle_required';
  static const String reminderDateRequired = 'reminder_date_required';
  static const String reminderSaved = 'reminder_saved';

  // Expenses
  static const String expenseFine = 'expense_fine';
  static const String expenseWashing = 'expense_washing';
  static const String expenseParking = 'expense_parking';
  static const String expenseOthers = 'expense_others';
  static const String paymentBank = 'payment_bank';
  static const String paymentNagad = 'payment_nagad';
  static const String paymentBkash = 'payment_bkash';
  static const String paymentCash = 'payment_cash';

  // Main screen tabs and header
  static const String navHome = 'nav_home';
  static const String navGarage = 'nav_garage';
  static const String navRentals = 'nav_rentals';
  static const String navReports = 'nav_reports';
  static const String navSettings = 'nav_settings';
  static const String navNotifications = 'nav_notifications';
  static const String mainWelcome = 'main_welcome';

  // Coming soon
  static const String comingSoon = 'coming_soon';
  static const String comingSoonMessage = 'coming_soon_message';

  // Profile
  static const String settingsAccountSettings = 'settings_account_settings';
  static const String settingsMyAccount = 'settings_my_account';
  static const String settingsChangePassword = 'settings_change_password';
  static const String settingsNotification = 'settings_notification';
  static const String settingsPreferences = 'settings_preferences';
  static const String settingsTheme = 'settings_theme';
  static const String settingsLanguage = 'settings_language';
  static const String settingsCurrentLanguage = 'settings_current_language';
  static const String settingsPayment = 'settings_payment';
  static const String settingsUpgradePremium = 'settings_upgrade_premium';
  static const String settingsSupport = 'settings_support';
  static const String settingsHelpCenter = 'settings_help_center';
  static const String settingsTerms = 'settings_terms';
  static const String settingsPrivacy = 'settings_privacy';
  static const String settingsLogout = 'settings_logout';

  // Language
  static const String languageEnglish = 'language_english';
  static const String languageBengali = 'language_bengali';
  static const String languageArabic = 'language_arabic';
  static const String languageSuggested = 'language_suggested';
  static const String languageOthers = 'language_others';
  static const String languageSave = 'language_save';

  // Errors
  static const String errorUnknown = 'error_unknown';
  static const String errorNoInternet = 'error_no_internet';
  static const String errorTimeout = 'error_timeout';
  static const String errorSessionExpired = 'error_session_expired';
  static const String errorBadRequest = 'error_bad_request';
  static const String errorUnauthorized = 'error_unauthorized';
  static const String errorForbidden = 'error_forbidden';
  static const String errorNotFound = 'error_not_found';
  static const String errorValidation = 'error_validation';
  static const String errorServer = 'error_server';
  static const String errorRequestFailed = 'error_request_failed';
  static const String errorRetry = 'error_retry';

  // Screen states
  static const String stateLoading = 'state_loading';
  static const String stateEmptyTitle = 'state_empty_title';
  static const String stateEmptyMessage = 'state_empty_message';
  static const String stateErrorTitle = 'state_error_title';
  static const String stateOfflineTitle = 'state_offline_title';
  static const String stateOfflineMessage = 'state_offline_message';
  static const String stateRefreshFailed = 'state_refresh_failed';

  // Dev scenario switcher (debug builds only)
  static const String devScenarioBadge = 'dev_scenario_badge';
  static const String devScenarioLive = 'dev_scenario_live';
  static const String devScenarioLoading = 'dev_scenario_loading';
  static const String devScenarioEmpty = 'dev_scenario_empty';
  static const String devScenarioError = 'dev_scenario_error';
  static const String devScenarioOffline = 'dev_scenario_offline';

  // Form validation
  static const String validationEmailRequired = 'validation_email_required';
  static const String validationEmailInvalid = 'validation_email_invalid';
  static const String validationPasswordRequired =
      'validation_password_required';
  static const String validationPasswordTooShort =
      'validation_password_too_short';
  static const String validationFieldRequired = 'validation_field_required';
  static const String validationFieldDefault = 'validation_field_default';
  static const String validationConfirmPasswordRequired =
      'validation_confirm_password_required';
  static const String validationPasswordMismatch =
      'validation_password_mismatch';
}
