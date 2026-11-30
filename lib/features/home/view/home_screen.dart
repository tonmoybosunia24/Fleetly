import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/home/controller/home_controller.dart';
import 'package:fleetly/features/home/widgets/home_content.dart';
import 'package:fleetly/features/home/widgets/home_skeleton.dart';
import 'package:fleetly/features/home/widgets/home_start_trip_button.dart';
import 'package:fleetly/features/main/widgets/main_app_bar.dart';

/// The home tab of the main screen: the user header, this month's overview for all vehicles or one, quick actions, upcoming reminders, recent expenses and a floating "Start Trip" button.
class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: const MainAppBar(),
      floatingActionButton: HomeStartTripButton(onTap: () {}),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: Obx(
            () => CustomStateView(
              state: controller.state.value,
              isRetrying: controller.isLoading.value,
              errorMessage: controller.errorMessage.value,
              onRetry: controller.fetchData,
              loadingChild: const HomeSkeleton(),
              child: const HomeContent(),
            ),
          ),
        ),
      ),
    );
  }
}
