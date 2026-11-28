import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/home/controller/home_controller.dart';
import 'package:fleetly/features/main/widgets/main_app_bar.dart';

/// The home tab of the main screen. Shows a coming soon placeholder until the screen is built.
class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(),
      body: const CustomComingSoon(icon: IconPath.home),
    );
  }
}
