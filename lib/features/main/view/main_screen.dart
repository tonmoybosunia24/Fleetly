import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fleetly/features/garage/view/garage_screen.dart';
import 'package:fleetly/features/home/view/home_screen.dart';
import 'package:fleetly/features/main/controller/main_controller.dart';
import 'package:fleetly/features/main/widgets/main_bottom_nav.dart';
import 'package:fleetly/features/settings/view/settings_screen.dart';
import 'package:fleetly/features/rentals/view/rentals_screen.dart';
import 'package:fleetly/features/reports/view/reports_screen.dart';

/// The app's main shell: shows the selected tab (Home, Garage, Rentals, Reports, Settings) above the bottom navigation bar. IndexedStack keeps every tab alive, so scroll position and state survive switching tabs.
class MainScreen extends GetView<MainController> {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex.value,
          children: const [
            HomeScreen(),
            GarageScreen(),
            RentalsScreen(),
            ReportsScreen(),
            SettingsScreen(),
          ],
        ),
      ),
      bottomNavigationBar: const MainBottomNav(),
    );
  }
}
