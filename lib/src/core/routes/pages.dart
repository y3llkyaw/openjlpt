library route_pages;

import 'package:material_ui/material_ui.dart';
import 'package:openjlpt/src/features/home/presentation/pages/pages.dart';
import 'package:openjlpt/src/features/library/presentation/pages/pages.dart';

import '/src/core/error/error.dart';
import 'routes.dart';

class AppRoute {
  static const initial = RoutesName.initial;
  static Route<dynamic> generate(RouteSettings? settings) {
    switch (settings?.name) {
      case RoutesName.initial:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) {
            return HomePage();
          },
        );
      // return const PageFadeTransition(child: HomePage()).build;
      case RoutesName.library:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) {
            return LibraryPage();
          },
        );
      default:
        // If there is no such named route in the switch statement
        throw const RouteException('Route not found!');
    }
  }
}
