import 'package:get/get.dart';
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/main/model/main_tab_item.dart';

/// Manages the main screen: the bottom navigation tabs, which one is selected, and the user shown in the header. The order of [tabs] must match the screens in `MainScreen`.
class MainController extends GetxController {
  final List<MainTabItem> tabs = const [
    MainTabItem(icon: IconPath.home, label: AppStrings.navHome),
    MainTabItem(icon: IconPath.parkingAreaSquare, label: AppStrings.navGarage),
    MainTabItem(icon: IconPath.agreement, label: AppStrings.navRentals),
    MainTabItem(icon: IconPath.activity, label: AppStrings.navReports),
    MainTabItem(icon: IconPath.settings, label: AppStrings.navSettings),
  ];

  // The user's name and whether there are unread notifications (placeholders until login and notifications exist).
  final String userName = 'Md Tonmoy Bosunia';
  final bool hasUnreadNotifications = true;

  // The selected tab and switching between tabs.
  final RxInt currentIndex = 0.obs;
  void changeTab(int index) => currentIndex.value = index;
  void goHome() => changeTab(0);
}
