import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/rentals/controller/rentals_controller.dart';
import 'package:fleetly/features/main/controller/main_controller.dart';
import 'package:fleetly/features/main/widgets/main_app_bar.dart';

/// The rentals tab of the main screen. Shows a coming soon placeholder until the screen is built.
class RentalsScreen extends GetView<RentalsController> {
  const RentalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(),
      body: CustomComingSoon(
        icon: IconPath.agreement,
        onHomeTap: Get.find<MainController>().goHome,
      ),
    );
  }
}
