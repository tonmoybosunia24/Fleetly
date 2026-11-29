import 'package:get/route_manager.dart';
import 'package:fleetly/features/auth/binding/login_binding.dart';
import 'package:fleetly/features/auth/view/login_screen.dart';
import 'package:fleetly/features/auth/binding/register_binding.dart';
import 'package:fleetly/features/auth/view/register_screen.dart';
import 'package:fleetly/features/auth/binding/welcome_binding.dart';
import 'package:fleetly/features/auth/view/welcome_screen.dart';
import 'package:fleetly/features/main/binding/main_binding.dart';
import 'package:fleetly/features/main/view/main_screen.dart';
import 'package:fleetly/features/onboarding/binding/onboarding_binding.dart';
import 'package:fleetly/features/onboarding/view/onboarding_screen.dart';
import 'package:fleetly/features/settings/binding/language_binding.dart';
import 'package:fleetly/features/settings/view/language_screen.dart';
import 'package:fleetly/features/splash/binding/splash_binding.dart';
import 'package:fleetly/features/splash/view/splash_screen.dart';
import 'package:fleetly/routes/app_routes.dart';

export 'package:fleetly/routes/app_routes.dart';

/// The app's pages, each linked to its route and binding.
class AppPages {
  static final routes = [
    // Define the route for the splash screen
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),

    // Define the route for the onboarding screen
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
      binding: OnboardingBinding(),
    ),

    // Auth flow: welcome
    GetPage(
      name: AppRoutes.welcome,
      page: () => const WelcomeScreen(),
      binding: WelcomeBinding(),
    ),

    // Auth flow: login
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
    ),

    // Auth flow: register
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterScreen(),
      binding: RegisterBinding(),
    ),

    // Define the route for the main screen
    GetPage(
      name: AppRoutes.main,
      page: () => const MainScreen(),
      binding: MainBinding(),
    ),

    // Define the route for the language screen
    GetPage(
      name: AppRoutes.language,
      page: () => const LanguageScreen(),
      binding: LanguageBinding(),
    ),
  ];
}
