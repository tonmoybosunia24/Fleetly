import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:fleetly/app.dart';
import 'package:fleetly/core/core.dart';

/// The entry point of the app: prepares local storage, allows every device orientation, registers [StorageService] and starts [MyApp].
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init(); // Initialize GetStorage for local storage
  await initializeDateFormatting(); // Month and day names for every language, used by AppFormatters
  await SystemChrome.setPreferredOrientations(
    [],
  ); // Set preferred device orientations (empty list allows all orientations)
  Get.put<StorageService>(
    StorageService(),
    permanent: true,
  ); // Register StorageService as a permanent dependency using GetX
  runApp(const MyApp());
}
