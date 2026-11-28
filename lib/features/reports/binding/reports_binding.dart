import 'package:get/get.dart';

import '../controller/reports_controller.dart';

/// Registers [ReportsController] for the reports tab.
class ReportsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReportsController>(() => ReportsController());
  }
}
