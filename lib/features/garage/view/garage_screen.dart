import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/garage/controller/garage_controller.dart';
import 'package:fleetly/features/main/controller/main_controller.dart';
import 'package:fleetly/features/main/widgets/main_app_bar.dart';

/// The garage tab of the main screen. Shows a coming soon placeholder until the screen is built.
class GarageScreen extends GetView<GarageController> {
  const GarageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(),
      body: CustomComingSoon(
        icon: IconPath.parkingAreaSquare,
        onHomeTap: Get.find<MainController>().goHome,
      ),
    );
  }
}
