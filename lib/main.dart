import 'src/core/config/config.dart';

import 'package:material_ui/material_ui.dart';

import 're_name.dart';

Future<void> main() async {
  //  Here we are calling the Dependency Injection
  await DependencyInjection.init();
  //  This is the main app
  runApp(const RootApp());
}
