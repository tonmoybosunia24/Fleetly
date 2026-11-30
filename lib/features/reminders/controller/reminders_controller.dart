import 'package:get/get.dart';
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/reminders/model/reminders_reminder.dart';
import 'package:fleetly/features/reminders/repository/reminders_repository.dart';

/// Holds the state and filter logic of the reminders screen: loads reminders, groups them into Overdue, Due Soon and Upcoming, and lets the user filter by status.
class RemindersController extends GetxController with ViewStateMixin {
  final RemindersRepository _repository = Get.find<RemindersRepository>();

  // All loaded reminders.
  final RxList<Reminder> reminders = <Reminder>[].obs;

  // The active filter chip at the top of the screen.
  final Rx<ReminderFilter> selectedFilter = ReminderFilter.all.obs;

  // Loads reminders from the repository. ViewStateMixin calls this on init; retry and pull-to-refresh call it too.
  @override
  Future<void> fetchData() async {
    final response = await runLoad(_repository.getReminders);
    if (response == null) return;

    if (response.isSuccess) reminders.assignAll(response.data ?? const []);
    showResult(
      isSuccess: response.isSuccess,
      isEmpty: reminders.isEmpty,
      error: response.errorMessage,
      isOffline: response.error?.isNoInternet ?? false,
    );
  }

  // Switches the visible status filter.
  void selectFilter(ReminderFilter filter) {
    selectedFilter.value = filter;
  }

  // Reminders in [status] that match [selectedFilter], sorted soonest first.
  List<Reminder> itemsFor(ReminderStatus status) {
    final filter = selectedFilter.value;
    final matchesFilter = switch (filter) {
      ReminderFilter.all => true,
      ReminderFilter.overdue => status == ReminderStatus.overdue,
      ReminderFilter.dueSoon => status == ReminderStatus.dueSoon,
      ReminderFilter.upcoming => status == ReminderStatus.upcoming,
    };
    if (!matchesFilter) return const [];

    final filtered =
        reminders.where((item) => item.statusOn() == status).toList()
          ..sort((a, b) => a.expiryDate.compareTo(b.expiryDate));
    return filtered;
  }

  // Whether at least one reminder matches [selectedFilter].
  bool get hasVisibleItems =>
      itemsFor(ReminderStatus.overdue).isNotEmpty ||
      itemsFor(ReminderStatus.dueSoon).isNotEmpty ||
      itemsFor(ReminderStatus.upcoming).isNotEmpty;
}
