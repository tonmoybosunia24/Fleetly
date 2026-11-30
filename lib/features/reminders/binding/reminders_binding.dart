import 'package:get/get.dart';
import 'package:fleetly/features/reminders/controller/reminders_controller.dart';
import 'package:fleetly/features/reminders/repository/reminders_repository.dart';

/// Registers [RemindersRepository] and [RemindersController] for the reminders screen.
class RemindersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RemindersRepository>(() => RemindersRepository());
    Get.lazyPut<RemindersController>(() => RemindersController());
  }
}
