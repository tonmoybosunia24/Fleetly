import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:fleetly/core/core.dart';
import 'package:fleetly/routes/app_routes.dart';

/// Runs the app's startup work behind the splash screen, shows the app version, then opens onboarding, the welcome screen or the main screen.
class SplashController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();
  static const Duration _minSplashDuration = Duration(milliseconds: 1500);
  final RxString appVersion = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadVersion();
  }

  @override
  void onReady() {
    super.onReady();
    _start();
  }

  // Reads the version name of the installed app.
  Future<void> _loadVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (isClosed) return;
      appVersion.value = info.version;
    } catch (e, stackTrace) {
      AppLogger.logError('Could not read the app version', e, stackTrace);
    }
  }

  // Runs the startup work and the minimum display time in parallel, then navigates once both are done.
  Future<void> _start() async {
    final (nextRoute, _) = await (
      _resolveNextRoute(),
      Future<void>.delayed(_minSplashDuration),
    ).wait;
    if (isClosed) return;
    Get.offNamed(nextRoute);
  }

  // Startup work goes here (e.g. remote config, user profile). Returns the route to open next.
  Future<String> _resolveNextRoute() async {
    try {
      if (!_storage.hasOnboarded()) return AppRoutes.onboarding;
      return await _isLoggedIn() ? AppRoutes.main : AppRoutes.welcome;
    } catch (e, stackTrace) {
      AppLogger.logError('Splash startup failed', e, stackTrace);
      return AppRoutes.welcome;
    }
  }

  // A session counts as logged in if the access token is still valid, or if a refresh token exists (NetworkCaller refreshes an expired access token on the next request).
  Future<bool> _isLoggedIn() async {
    final accessToken = await _storage.getAccessToken();
    if (accessToken != null && !_storage.isAccessTokenExpired()) return true;

    final refreshToken = await _storage.getRefreshToken();
    return refreshToken != null;
  }
}
