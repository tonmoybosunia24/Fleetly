import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/garage/model/garage_vehicle.dart';
import 'package:fleetly/features/reminders/model/reminders_reminder.dart';
import 'package:fleetly/features/reminders/repository/reminders_repository.dart';

/// Holds the state and logic of the reminders screen and the Add A Reminder bottom sheet.
class RemindersController extends GetxController with ViewStateMixin {
  final RemindersRepository _repository = Get.find<RemindersRepository>();

  // All loaded reminders.
  final RxList<Reminder> reminders = <Reminder>[].obs;

  // The active filter chip at the top of the screen.
  final Rx<ReminderFilter> selectedFilter = ReminderFilter.all.obs;

  // Vehicles available in the Add A Reminder dropdown.
  final RxList<Vehicle> vehicles = <Vehicle>[].obs;

  // Add A Reminder sheet form state.
  final TextEditingController documentNameController = TextEditingController();
  final Rxn<Vehicle> selectedVehicle = Rxn<Vehicle>();
  final RxBool isVehicleMenuOpen = false.obs;
  final Rx<ReminderType> selectedDocumentType = ReminderType.insurance.obs;
  final Rxn<DateTime> selectedExpiryDate = Rxn<DateTime>();
  final RxBool remindMe = true.obs;
  final RxnString formError = RxnString();
  final RxBool isSubmitting = false.obs;

  @override
  void onClose() {
    documentNameController.dispose();
    super.onClose();
  }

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

  // Resets the Add A Reminder form and ensures vehicles are loaded before opening the sheet.
  Future<void> prepareAddSheet() async {
    selectedVehicle.value = null;
    isVehicleMenuOpen.value = false;
    selectedDocumentType.value = ReminderType.insurance;
    selectedExpiryDate.value = null;
    documentNameController.clear();
    remindMe.value = true;
    formError.value = null;

    if (vehicles.isEmpty) {
      final response = await _repository.getVehicles();
      if (isClosed) return;
      if (response.isSuccess) {
        vehicles.assignAll(response.data ?? const []);
      }
    }
  }

  void onVehicleMenuOpened() => isVehicleMenuOpen.value = true;

  void onVehicleMenuClosed() => isVehicleMenuOpen.value = false;

  // Picks a vehicle from the inline dropdown.
  void pickVehicle(Vehicle vehicle) {
    isVehicleMenuOpen.value = false;
    selectedVehicle.value = vehicle;
    formError.value = null;
  }

  // Picks a document type in the Add A Reminder sheet.
  void selectDocumentType(ReminderType type) {
    selectedDocumentType.value = type;
  }

  // Picks an expiry date in the Add A Reminder sheet.
  void setExpiryDate(DateTime date) {
    selectedExpiryDate.value = date;
    formError.value = null;
  }

  // Toggles the 7-day advance reminder switch.
  void toggleRemindMe(bool value) {
    remindMe.value = value;
  }

  // Validates and saves a new reminder. Returns true when saved so the sheet can close.
  Future<bool> saveReminder() async {
    final vehicle = selectedVehicle.value;
    if (vehicle == null) {
      formError.value = AppStrings.reminderVehicleRequired.tr;
      return false;
    }

    final expiry = selectedExpiryDate.value;
    if (expiry == null) {
      formError.value = AppStrings.reminderDateRequired.tr;
      return false;
    }

    formError.value = null;
    isSubmitting.value = true;
    final response = await _repository.addReminder(
      vehicle: vehicle,
      type: selectedDocumentType.value,
      expiryDate: expiry,
      documentName: documentNameController.text,
      remindBeforeExpiry: remindMe.value,
    );
    if (isClosed) return false;
    isSubmitting.value = false;

    if (response.isSuccess && response.data != null) {
      reminders.add(response.data!);
      state.value = ViewState.content;
      return true;
    }

    formError.value = response.errorMessage.isEmpty
        ? AppStrings.errorUnknown.tr
        : response.errorMessage;
    return false;
  }
}
