library dependency_injection;

import 'package:material_ui/material_ui.dart';
import 'package:openjlpt/src/core/services/services.dart';

class DependencyInjection {
  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    final db = DatabaseServices.instance.database;
  }
}
