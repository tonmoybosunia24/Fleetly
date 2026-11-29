import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:fleetly/routes/app_routes.dart';

/// Manages the OTP verification screen: the entered code, the resend countdown and submitting the code. Receives the email the code was sent to as the route argument.
class OtpVerificationController extends GetxController {
  // Number of digits in the code.
  static const int codeLength = 6;

  static const Duration _resendDelay = Duration(seconds: 90);
  final String email = Get.arguments as String? ?? '';
  final TextEditingController codeController = TextEditingController();
  final RxInt secondsLeft = 0.obs;

  // Set when submitting an incomplete code, cleared once the code is complete.
  final RxBool showCodeError = false.obs;

  Timer? _timer;

  bool get canResend => secondsLeft.value == 0;

  // The remaining wait as m:ss, e.g. 1:30.
  String get countdownText {
    final minutes = secondsLeft.value ~/ 60;
    final seconds = (secondsLeft.value % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  void onInit() {
    super.onInit();
    codeController.addListener(_onCodeChanged);
    _startCountdown();
  }

  void _onCodeChanged() {
    if (codeController.text.length == codeLength) showCodeError.value = false;
  }

  void _startCountdown() {
    _timer?.cancel();
    secondsLeft.value = _resendDelay.inSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsLeft.value <= 1) {
        secondsLeft.value = 0;
        timer.cancel();
        return;
      }
      secondsLeft.value--;
    });
  }

  // Only pops when there's a previous route.
  void goBack() {
    if (Get.key.currentState?.canPop() ?? false) Get.back();
  }

  // Requests a new code once the countdown is over. Call the resend API through a repository here once the backend is ready.
  void resend() {
    if (!canResend) return;
    codeController.clear();
    showCodeError.value = false;
    _startCountdown();
  }

  // Checks that the code is complete and opens the new password screen. Verify the code through a repository here once the backend is ready.
  void submit() {
    if (codeController.text.length < codeLength) {
      showCodeError.value = true;
      return;
    }
    Get.offNamed(AppRoutes.changePassword, arguments: email);
  }

  @override
  void onClose() {
    _timer?.cancel();
    codeController.removeListener(_onCodeChanged);
    codeController.dispose();
    super.onClose();
  }
}
